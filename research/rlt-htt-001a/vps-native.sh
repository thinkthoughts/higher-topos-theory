#!/usr/bin/env bash
# Native replay only; run as non-root on a separate VPS.
# Usage: bash vps-native.sh prepare ; then bash vps-native.sh full WORKSPACE
set -euo pipefail
H=280e3573f495e30c0a20d8ab776b432878d447ef
B=6a9de5772cae0e0707afff758f9b370d7a184f06
export PATH="$HOME/.elan/bin:$PATH"
export ELAN_TOOLCHAIN=leanprover/lean4:v4.36.0
export LEAN_NUM_THREADS=2
umask 077
test "$(id -u)" != 0
mode="$1"
case "$mode" in
 prepare) W=$(mktemp -d "$HOME/rlt-htt-001a-vps.XXXXXX"); mkdir "$W/evidence"; echo "WORKSPACE=$W";;
 full) W=$(realpath "$2"); test -f "$W/evidence/targeted.completed";;
 *) exit 2;;
esac
E="$W/evidence"
logrun() {
 local n=$1 rc=0; shift
 printf '%q ' "$@" > "$E/$n.command"; echo >> "$E/$n.command"
 "$@" > "$E/$n.log" 2>&1 || rc=$?
 printf '%s\t%s\n' "$n" "$rc" >> "$E/exits.tsv"
 if ((rc)); then tail -40 "$E/$n.log" >&2; echo "STOP $n exit $rc; evidence $E"; exit "$rc"; fi
}
seal() { (cd "$E"; find . -type f ! -name SHA256SUMS -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS); }
trap seal EXIT
if [[ "$mode" == prepare ]]; then
 { date -u; uname -a; git --version; python3 --version; df -h "$W"; free -h; } > "$E/environment.txt"
 (( $(df -Pk "$W" | awk 'NR==2 {print $4}') >= 30*1024*1024 )) || { echo "BLOCKED: less than 30 GiB free"; exit 2; }
 command -v elan; command -v lean; command -v lake
 python3 -c 'import zstandard' || { echo "BLOCKED: install zstandard in an isolated Python environment"; exit 2; }
 logrun clone git clone --no-checkout https://github.com/higher-category-formalization/higher-topos-theory.git "$W/book"
 cd "$W/book"
 logrun fetch-pr git fetch --no-tags origin refs/pull/1986/head
 [[ "$(git rev-parse FETCH_HEAD)" == "$H" ]] || { echo "BLOCKED: PR head moved"; exit 2; }
 [[ "$(git rev-parse "$H^")" == "$B" ]]
 git show -s --format='%H %T %P' "$B" "$H" > "$E/commits.txt"
 git diff --binary "$B" "$H" > "$E/candidate.diff"
 git rev-parse origin/main > "$E/current-main.txt"
 logrun merge-worktree git worktree add --detach "$W/mergecheck" origin/main
 logrun merge-check git -C "$W/mergecheck" -c user.name="RLT reviewer" -c user.email="reviewer@localhost" merge --no-commit --no-ff "$H"
 git -C "$W/mergecheck" rev-parse -q --verify MERGE_HEAD >/dev/null && git -C "$W/mergecheck" merge --abort || true
 logrun merge-cleanup git worktree remove "$W/mergecheck"
 logrun base git checkout --detach "$B"
 [[ "$(cat lean-toolchain)" == "$ELAN_TOOLCHAIN" ]]
 logrun lean-version lean --version
 logrun lake-version lake --version
 sha256sum "$(elan which lean)" "$(elan which lake)" > "$E/toolchain-sha256.txt"
 logrun mathlib-cache timeout 3600 lake exe cache get
 logrun exact-base-cache timeout 3600 python3 tools/get-cache.py --commit "$B"
 logrun candidate git checkout --detach "$H"
 sha256sum lean-toolchain lakefile.toml lake-manifest.json > "$E/input-sha256.txt"
 logrun pins python3 -c '
import json,pathlib,subprocess
m=json.load(open("lake-manifest.json"))
for p in m["packages"]:
    d=pathlib.Path(m["packagesDir"])/p["name"].strip("«»")
    a=subprocess.check_output(["git","-C",str(d),"rev-parse","HEAD"],text=True).strip()
    print(p["name"],p["rev"],a)
    assert a==p["rev"], p["name"]
'
 # Remove only changed outputs in the newly created disposable checkout.
 find .lake/build -type f \( -path '*/HigherToposTheory/Chapter4/StrictKanHomotopyLimits.*' -o -path '*/HigherToposTheory/Chapter5/PrLLimits.*' -o -path '*/Examples/PrLLimits.*' -o -path '*/tests/PublicAPI/Chapter4/StrictKanHomotopyLimits.*' -o -path '*/tests/PublicAPI/Chapter5/PrLLimits.*' \) -print -delete > "$E/removed-outputs.txt"
 logrun generate-root python3 tools/generate_root.py --write
 logrun root-check python3 tools/generate_root.py --check
 logrun targeted timeout 5400 lake --wfail build HigherToposTheory.Chapter4.StrictKanHomotopyLimits HigherToposTheory.Chapter5.PrLLimits Examples.PrLLimits tests.PublicAPI.Chapter4.StrictKanHomotopyLimits tests.PublicAPI.Chapter5.PrLLimits HigherToposTheory tests.AxiomAudit
 logrun audit timeout 1800 lake env lean tests/AxiomAudit.lean
 logrun ledger python3 tools/check_ledger_drift.py
 logrun python-tests python3 -m unittest tests.test_generate_root tests.test_source_index tests.test_ledger_drift
 logrun source-index timeout 600 bash -o pipefail -c 'curl -fsSL https://www.math.ias.edu/~lurie/papers/HTT.pdf | python3 tools/check_source_index.py -'
 python3 - "$E/PrintAxioms.lean" <<'PY'
import pathlib,re,sys
s=pathlib.Path("tests/PublicAPI/Chapter5/PrLLimits.lean").read_text()
ns=re.findall(r"``(HigherToposTheory\.PrLLimits\.[\w]+)",s)
assert len(ns)==27 and len(set(ns))==27
ns.append("HigherToposTheory.strictKanConeNerve_eq")
pathlib.Path(sys.argv[1]).write_text("import HigherToposTheory\n"+"\n".join("#print axioms "+n for n in ns)+"\n")
PY
 logrun axioms timeout 1800 lake env lean "$E/PrintAxioms.lean"
 cat > "$E/Valid.lean" <<'LEAN'
import tests.AxiomAudit
namespace RLTHTTControl
theorem valid : True := True.intro
end RLTHTTControl
#assert_standard_axioms RLTHTTControl
LEAN
 cat > "$E/Invalid.lean" <<'LEAN'
import HigherToposTheory
theorem rltHTTInvalid : False := by trivial
LEAN
 cat > "$E/Unauthorized.lean" <<'LEAN'
import tests.AxiomAudit
namespace RLTHTTControl
axiom counterfeit : False
theorem contaminated : False := counterfeit
end RLTHTTControl
#assert_standard_axioms RLTHTTControl
LEAN
 logrun valid-control timeout 1800 lake env lean "$E/Valid.lean"
 reject() {
   local name=$1 file=$2 marker=$3 rc=0
   timeout 1800 lake env lean "$file" > "$E/$name.log" 2>&1 || rc=$?
   printf '%s\t%s\n' "$name" "$rc" >> "$E/exits.tsv"
   [[ "$rc" == 1 ]] && grep -qi "$marker" "$E/$name.log" || { echo "Unexpected outcome $name ($rc)"; exit 2; }
 }
 reject invalid-control "$E/Invalid.lean" 'tactic.*failed'
 reject unauthorized-control "$E/Unauthorized.lean" 'non-standard axioms'
 git status --short > "$E/status.txt"
 touch "$E/targeted.completed"
 echo "Targeted phase complete. Inspect logs before full phase. WORKSPACE=$W"
else
 cd "$W/book"
 [[ "$(git rev-parse HEAD)" == "$H" ]]
 git diff --name-only | grep -vx HigherToposTheory.lean > "$E/unexpected-changes.txt" || true
 [[ ! -s "$E/unexpected-changes.txt" ]]
 logrun full-root-check python3 tools/generate_root.py --check
 logrun full-native timeout 7200 lake --wfail build
 logrun full-audit timeout 1800 lake env lean tests/AxiomAudit.lean
 touch "$E/full.completed"
 echo "Full native phase complete. RLT-RV and source applicability remain separate. Evidence $E"
fi
