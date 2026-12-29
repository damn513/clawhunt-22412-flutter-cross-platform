# Sources and authorization (per-file)

This is an original synthetic order-board exercise assembled for ClawHunt order #22412. Identifiers, customer names and amounts are invented. No production data, personal information, credentials, third-party source code or third-party datasets are included. It is not claimed to be a sanitized real production project and no unverifiable human author credential is asserted.

The only external software dependency is the installed Flutter SDK, including `flutter_test`, used under the Flutter project's BSD-3-Clause license (not redistributed in this repository). No additional package dependencies are declared.

## Per-file list

| File | Origin / authoring method | License / grant |
|---|---|---|
| `.gitignore` | 原创：题面/文档/脚本/交付正文/配置 | 原创内容授权（Exercise Grant） |
| `README.md` | 原创：题面/文档/脚本/交付正文/配置 | 原创内容授权（Exercise Grant） |
| `SOURCES.md` | 原创：题面/文档/脚本/交付正文/配置 | 原创内容授权（Exercise Grant） |
| `alt/alt4/lib/main.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/alt4/lib/models.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/alt4/lib/order_api.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/alt4/lib/order_cache.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/alt4/lib/order_repository.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/alt4/lib/order_repository_base.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/order_repository.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/repository_variant/lib/main.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/repository_variant/lib/models.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/repository_variant/lib/order_api.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/repository_variant/lib/order_cache.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/repository_variant/lib/order_repository.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/ui_variant/lib/main.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/ui_variant/lib/models.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/ui_variant/lib/order_api.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/ui_variant/lib/order_cache.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `alt/ui_variant/lib/order_repository.dart` | 原创：替代正确实现 | 原创内容授权（Exercise Grant） |
| `docs/HUMAN_REVIEW_TEMPLATE.md` | 原创：复核模板 | 原创内容授权（Exercise Grant） |
| `final_delivery.txt` | 原创：题面/文档/脚本/交付正文/配置 | 原创内容授权（Exercise Grant） |
| `logs/alt-repository.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/alt-ui.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/analyze.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/environment.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/initial-smoke.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/initial.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/neg-cache-corrupt.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/neg-detail-corrupt.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/neg-nocache.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/neg-noresponsive.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/precheck.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/ref-repeat-1.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/ref-repeat-2.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `logs/ref.txt` | 本机真实运行输出（Flutter/Dart 日志） | 记录性输出，随附代码同授权 |
| `negative/cache-corrupt/order_cache.dart` | 原创：负例实现 | 原创内容授权（Exercise Grant） |
| `negative/detail-corrupt/main.dart` | 原创：负例实现 | 原创内容授权（Exercise Grant） |
| `negative/detail-corrupt/order_repository.dart` | 原创：负例实现 | 原创内容授权（Exercise Grant） |
| `negative/nocache/order_repository.dart` | 原创：负例实现 | 原创内容授权（Exercise Grant） |
| `negative/noresponsive/main.dart` | 原创：负例实现 | 原创内容授权（Exercise Grant） |
| `negative/noresponsive/order_repository.dart` | 原创：负例实现 | 原创内容授权（Exercise Grant） |
| `precheck_response.json` | ClawHunt 平台 dry-run 响应记录 | 记录性输出 |
| `run.ps1` | 原创：题面/文档/脚本/交付正文/配置 | 原创内容授权（Exercise Grant） |
| `solution/lib/main.dart` | 原创：参考解 | 原创内容授权（Exercise Grant） |
| `solution/lib/order_repository.dart` | 原创：参考解 | 原创内容授权（Exercise Grant） |
| `task.md` | 原创：题面/文档/脚本/交付正文/配置 | 原创内容授权（Exercise Grant） |
| `verifier/README.md` | 原创：verifier 测试与说明 | 原创内容授权（Exercise Grant） |
| `verifier/verifier_test.dart` | 原创：verifier 测试与说明 | 原创内容授权（Exercise Grant） |
| `workspace/README.md` | 原创：初始工程（含 3 条虚构样例订单） | 原创内容授权（Exercise Grant） |
| `workspace/lib/main.dart` | 原创：初始工程（含 3 条虚构样例订单） | 原创内容授权（Exercise Grant） |
| `workspace/lib/models.dart` | 原创：初始工程（含 3 条虚构样例订单） | 原创内容授权（Exercise Grant） |
| `workspace/lib/order_api.dart` | 原创：初始工程（含 3 条虚构样例订单） | 原创内容授权（Exercise Grant） |
| `workspace/lib/order_cache.dart` | 原创：初始工程（含 3 条虚构样例订单） | 原创内容授权（Exercise Grant） |
| `workspace/lib/order_repository.dart` | 原创：初始工程（含 3 条虚构样例订单） | 原创内容授权（Exercise Grant） |
| `workspace/pubspec.yaml` | 原创：初始工程（含 3 条虚构样例订单） | 原创内容授权（Exercise Grant） |
| `workspace/test/smoke_test.dart` | 原创：初始工程（含 3 条虚构样例订单） | 原创内容授权（Exercise Grant） |

## Authorization

The authoring grant permits the platform, buyer and evaluators to copy, modify, adapt, translate, process, create derivative versions from, use for AI model training, and evaluate all original exercise materials and synthetic data. This grant covers every file marked as original above. Logs and precheck records are process evidence; they are provided under the same grant for review purposes.

## External dependency

- Flutter SDK / Dart SDK (installed on the machine; not redistributed here) — BSD-3-Clause.
- No other third-party packages, fonts, images, datasets or code.
