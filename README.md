# ClawHunt 22412 v3

Run on Flutter 3.50.4 / Dart 3.14.4:

    . D:\agentwork\env.ps1
    .\run.ps1 -Mode ref

Modes are `ref`, `initial`, `neg-nocache`, `neg-noresponsive`,
`neg-cache-corrupt`, `neg-detail-corrupt`, `alt-repository`, `alt-ui`, and
`analyze`. They create isolated builds, run
`flutter pub get --offline`, then run verifier tests or `flutter analyze`. No account,
secret, paid service or network is required after SDK setup.

The verifier is copied into each build. `initial` is the starter state; smoke
passes while verifier cases fail. `alt-repository` and `alt-ui` are distinct
correct implementations. Negative logs record actual failing test names and
exit codes. Each mode has one canonical raw run log under `logs/`; obsolete
duplicate `logs_*.txt` files are not part of this v3 evidence set.

Human engineer review is pending. The Codex AI contract review is not a
substitute; see `docs/HUMAN_REVIEW_TEMPLATE.md`. A performance benchmark is
not applicable to three local synthetic orders; interaction and resize
regressions are covered.

## Verification snapshot

| Mode | Actual result | Canonical evidence |
|---|---|---|
| ref | 11 passed, exit 0 | `logs/ref.txt` |
| ref repeat 1/2 | 11 passed each, exit 0 | `logs/ref-repeat-1.txt`, `logs/ref-repeat-2.txt` |
| initial | isolated smoke passed; full run smoke passed plus 10 verifier failures, exit 1 | `logs/initial-smoke.txt`, `logs/initial.txt` |
| neg-nocache | V2, V7 failed, exit 1 | `logs/neg-nocache.txt` |
| neg-noresponsive | V5, V6 failed, exit 1 | `logs/neg-noresponsive.txt` |
| neg-cache-corrupt | V1, V2 failed, exit 1 | `logs/neg-cache-corrupt.txt` |
| neg-detail-corrupt | V5, V10 failed, exit 1 | `logs/neg-detail-corrupt.txt` |
| alt-repository / alt-ui | 11 passed each, exit 0 | `logs/alt-repository.txt`, `logs/alt-ui.txt` |
| analyze | no issues, exit 0 | `logs/analyze.txt` |

Environment command and raw version output are in `logs/environment.txt`.
These files are local captured process output, not hand-written expected
transcripts. The latest read-only platform preview is recorded in
`precheck_response.json`, with a key-free request/result note in
`logs/precheck.txt`.
