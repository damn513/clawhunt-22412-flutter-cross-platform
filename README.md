# Flutter 跨端订单看板（ClawHunt #22412 交付）

一道中等难度的 Flutter「跨端适配 + 离线缓存」编程题，包含任务说明、初始 workspace、参考解和 verifier。

- 题目：`task.md`
- 环境：Flutter 3.50.4 / Dart 3.14.4（Windows）
- 运行命令：`flutter pub get && flutter test`

## 目录

| 路径 | 内容 |
|---|---|
| `task.md` | 任务说明、公开契约、Widget Key、验收标准 |
| `workspace/` | 初始工程（`flutter test` 仅 smoke 通过） |
| `solution/` | 参考解（覆盖 `workspace/lib/` 下对应文件） |
| `verifier/` | verifier 测试（复制到 `workspace/test/` 后运行） |
| `negative/nocache/` | 负例：无缓存回退，应失败 |
| `alt/alt4/` | 替代正确实现：换一种 `OrderRepository` 内部结构，应通过 |
| `logs/` | 真实验证输出 |
| `run.ps1` | Windows 一键跑 ref / initial / neg-* |

## 快速复现

```powershell
# 需要已安装 Flutter 3.50.4 / Dart 3.14.4
.\run.ps1 -Mode ref                # 预期：All tests passed（11）
.\run.ps1 -Mode initial            # 预期：仅 smoke 通过（1 passed, 10 failed）
.\run.ps1 -Mode neg-nocache        # 预期：V2、V7 失败
.\run.ps1 -Mode neg-noresponsive   # 预期：V5、V6 失败
```

替代实现 `alt/alt4`：

1. 复制 `workspace/` 到临时目录；
2. 用 `alt/alt4/lib/*` 覆盖临时目录的 `lib/`；
3. 把 `verifier/verifier_test.dart` 复制到 `test/`；
4. `flutter pub get && flutter test`，预期 11 passed。

## 真实验证记录

见 `logs/`：

- `logs_ref.txt`：参考解 11 passed
- `logs_initial.txt`：初始工程 1 passed, 10 failed
- `logs_neg_nocache.txt`：无缓存回退负例，V2/V7 失败
- `logs_neg_noresponsive.txt`：无响应式负例，V5/V6 失败
- `logs_alt.txt`：替代实现 11 passed
- `logs_flutter_version.txt`：环境版本

## 公开契约（摘要）

- 模型：`Order(id, customer, amountCents, status)`，`OrderStatus { pending, paid, cancelled }`（`models.dart`）
- 接口：`OrderApi.fetchOrders()`、`OrderCache.read/write`、`OrderRepository.load({bool forceRefresh = false})`
- `OrderLoadResult`：`orders`、`fromCache`、`offline`
- UI 入口：`OrderApp(repository: ...)`
- 宽度断点：`< 600` 逻辑像素为单栏列表/详情页；`>= 600` 为列表 + 详情 pane；重设尺寸后保留筛选
- Widget Key：`order-list`、`order-detail-pane`、`order-offline-badge`、`order-error`、`order-retry`、`order-empty`、`order-filter-{all,pending,paid,cancelled}`、`order-item-<id>`

## 来源与授权

全部代码与素材原创、虚构，不含真实生产数据、隐私或凭证；不使用第三方内容。详见 `SOURCES.md`。授权用于 AI 模型训练与评测及改写加工。
