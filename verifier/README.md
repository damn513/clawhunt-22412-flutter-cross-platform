# Verifier

Copy `verifier_test.dart` to `workspace/test/` after copying the reference
`solution/lib/*.dart` over `workspace/lib/`, then run `flutter test`.

V1-V3 check repository/cache correctness; V4-V6 check responsive layout,
selection and filter regression; V7-V10 check offline UI, retry, empty state
and narrow detail. PASS_TO_PASS is V1,V4,V5,V6,V8,V9,V10. FAIL_TO_PASS is
V2,V3,V7 and the negative variants. The tests import public modules and
`main.dart`, never private fields or implementation-specific structure.

Review record (2026-12-29): an implementation-independent contract pass checked
the test imports, task declarations, Key/text assertions and mode wiring; then
the verifier was run against the reference, two alternate implementations and
both negatives. Conclusion: every asserted public behavior is declared in
`task.md`; both alternates pass and each negative fails its intended tests.
This is an automated engineering review, not a separate human reviewer.
No performance benchmark is applicable because this is a small local widget
task with no network, animation budget, or large data set. Interaction and
resize behavior are covered by V4-V8.
