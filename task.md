# Flutter 移动端跨端适配：订单看板

## 背景与目标
客户原话是“真实开发场景全栈任务/用户轨迹（跨端适配）”，且“一单交一题”。请在给定 Flutter 工程中完成订单看板的数据加载与跨端 UI 适配，使同一业务在窄屏移动端和宽屏桌面端可用。

## 功能需求
实现 `OrderRepository.load`：成功从 `OrderApi` 取数并写入 `OrderCache`；API 失败时从缓存回退并标记离线；无缓存时保留错误。实现 `OrderApp`：加载、错误重试、离线提示、空态、状态筛选、订单详情；宽度 >=600 显示列表和详情双栏，窄于 600 点击列表项进入详情页。筛选结果在窗口改变宽度后保持。

## 公开契约
分别从 `lib/models.dart`、`lib/order_api.dart`、`lib/order_cache.dart`、`lib/order_repository.dart` 导入 `OrderStatus`、`Order`、`OrderApi`、`OrderCache`、`OrderRepository`、`OrderLoadResult`、`MockOrderApi`、`InMemoryOrderCache`。`Order` 字段为 `id:String`、`customer:String`、`amountCents:int`、`status:OrderStatus`。`OrderApi.fetchOrders()` 返回 `Future<List<Order>>`；`OrderCache.write(List<Order>)` 返回 `Future<void>`，`read()` 返回 `Future<List<Order>?>`。`OrderRepository` 构造函数接收 `api` 与 `cache`，`load({bool forceRefresh=false})` 返回 `Future<OrderLoadResult>`；结果公开 `orders`、`fromCache`、`offline`。`lib/main.dart` 必须导出 `OrderApp`，并提供 `main()`.

## UI 约定
必须使用这些 Widget Key：`order-list`、`order-detail-pane`、`order-offline-badge`、`order-retry`、`order-error`、`order-empty`、`order-filter-all`、`order-filter-pending`、`order-filter-paid`、`order-filter-cancelled`、`order-item-<id>`。详情文案必须包含 `订单号：<id>`、`客户：<customer>`、`金额：¥<amount>`、`状态：<中文状态>`；筛选标签文案为 `全部`、`待处理`、`已支付`、`已取消`，离线文案为 `离线：显示缓存数据`，错误文案为 `加载失败`，空态文案为 `暂无订单`，重试按钮为 `重试`.

## 验收标准
1. 平台完整性：题面、初始 workspace、参考解、verifier、来源授权说明齐全。
2. 可复现：Flutter 3.50.4 / Dart 3.14.4 下 `flutter pub get --offline && flutter test` 可运行，测试可离线复现，无账号、密钥或网络。
3. 验证质量：verifier 覆盖成功加载、缓存回退、错误、筛选、详情、重试、空态、宽窄布局和回归；独立复核记录在 `verifier/README.md`.
4. 实现判别：不得删测、写死测试结果或破坏已有接口；参考解和不同结构的正确实现全通过，至少两个负例失败。
5. 来源合规：所有代码为资深工程师为本题构建的脱敏业务示例，来源、逐文件清单、许可证和 AI 训练/评测及改写授权在 `SOURCES.md`.
6. 功能逐项：成功写缓存(V1)、缓存回退(V2)、无缓存报错(V3)、窄屏列表(V4)、宽屏详情(V5)、筛选跨 resize(V6)、离线标志(V7)、重试(V8)、空态(V9)、窄屏详情(V10).

## 约束与运行
保留模块关系和已有行为；不得删除测试、绕过 verifier、把订单数据写死在 repository 或改变公开 Key。工作区运行 `flutter pub get; flutter test`。完整验证由根目录 `run.ps1` 执行。SDK 约束为 `>=3.0.0 <4.0.0`，只依赖 Flutter SDK 自带 `flutter`/`flutter_test`，可离线运行。
