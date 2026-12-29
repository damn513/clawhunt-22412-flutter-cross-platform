# ClawHunt 22412 v2

Run on Flutter 3.50.4 / Dart 3.14.4:

    . D:\agentwork\env.ps1
    .\run.ps1 -Mode ref

Modes are `ref`, `initial`, `neg-nocache`, `neg-noresponsive`,
`alt-repository`, `alt-ui`, and `analyze`. They create isolated builds, run
`flutter pub get --offline`, then run verifier tests or `flutter analyze`. No account,
secret, paid service or network is required after SDK setup.

The verifier is copied into each build. `initial` is the starter state and
only its smoke test is expected to pass. The two alternate implementations
have different repository and UI structures. Negative logs record the
expected failing test names. The task does not include a performance benchmark:
the behavior is local, small and interaction driven; resize and interaction
regressions are tested.
