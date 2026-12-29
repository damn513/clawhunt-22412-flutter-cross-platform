# Verifier

Copy `verifier_test.dart` to `workspace/test/` after copying the reference
`solution/lib/*.dart` over `workspace/lib/`, then run `flutter test`.

## Coverage map

| Test | Assertions | Task contract |
|---|---|---|
| V1 | API result and cached list match field-by-field | Functional V1 |
| V2 | API failure returns field-identical cache and offline flags | Functional V2 |
| V3 | No-cache API error propagates | Functional V3 |
| V4 | Narrow list present, detail pane absent, all seeded IDs visible | Functional V4 |
| V5 | Wide detail pane; selected order's ID/customer/amount/status match data | Functional V5 |
| V6 | Exact visible ID set for all four filters before and after both resizes | Functional V6 |
| V7 | Offline badge and exact `离线：显示缓存数据` text | Functional V7 |
| V8 | Retry after transient error loads the seeded set | Functional V8 |
| V9 | Empty key and exact `暂无订单` text | Functional V9 |
| V10 | Narrow navigation detail fields match selected data object | Functional V10 |

Tests import only the declared public modules and `main.dart`; they inspect
public widgets, values and visible text, not private state. Expected display
fields derive from test `Order` objects. `negative/cache-corrupt` mutates a
cached customer and must fail V1/V2; `negative/detail-corrupt` renders incorrect
amount/status and must fail V5/V10. `negative/nocache` and
`negative/noresponsive` exercise V2/V7 and V5/V6 respectively.

PASS_TO_PASS: V1-V10 on reference, alt-repository and alt-ui. FAIL_TO_PASS:
initial verifier cases and the declared negative cases. See canonical logs in
`logs/`.

Review record (2026-12-29): Codex AI independently checked the public contract
mapping and mode wiring and ran the verifier against reference, alternates and
negative implementations. This is not a human engineer review. Human engineer
review is pending; `docs/HUMAN_REVIEW_TEMPLATE.md` is an unfilled template.
No performance benchmark is applicable to this small local widget task with
three synthetic orders and no network or animation budget. Interaction,
filtering, navigation and resize behavior are tested.
