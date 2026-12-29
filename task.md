# Flutter 移动端跨端适配：订单看板

## 背景与目标
客户原话是“真实开发场景全栈任务/用户轨迹（跨端适配）”，且“一单交一题”。请在给定 Flutter 工程中完成订单看板的数据加载与跨端 UI 适配，使同一业务在窄屏移动端和宽屏桌面端可用。

## 功能需求
实现 `OrderRepository.load`：成功从 `OrderApi` 取数并写入 `OrderCache`；API 失败时从缓存回退并标记离线；无缓存时保留错误。实现 `OrderApp`：加载、错误重试、离线提示、空态、状态筛选、订单详情；宽度 >=600 显示列表和详情双栏，窄于 600 点击列表项进入详情页。筛选结果在窗口改变宽度后保持。

## 公开契约
分别从 `lib/models.dart`、`lib/order_api.dart`、`lib/order_cache.dart`、`lib/order_repository.dart` 导入 `OrderStatus`、`Order`、`OrderApi`、`OrderCache`、`OrderRepository`、`OrderLoadResult`、`MockOrderApi`、`InMemoryOrderCache`。`Order` 字段为 `id:String`、`customer:String`、`amountCents:int`、`status:OrderStatus`。`OrderApi.fetchOrders()` 返回 `Future<List<Order>>`；`OrderCache.write(List<Order>)` 返回 `Future<void>`，`read()` 返回 `Future<List<Order>?>`。`OrderRepository` 构造函数接收 `api` 与 `cache`，`load({bool forceRefresh=false})` 返回 `Future<OrderLoadResult>`；结果公开 `orders`、`fromCache`、`offline`。`lib/main.dart` 必须导出 `OrderApp`，并提供 `main()`.

## UI 与文案约定
必须使用这些 Widget Key：`order-list`、`order-detail-pane`、`order-offline-badge`、`order-retry`、`order-error`、`order-empty`、`order-filter-all`、`order-filter-pending`、`order-filter-paid`、`order-filter-cancelled`、`order-item-<id>`。详情文案必须包含 `订单号：<id>`、`客户：<customer>`、`金额：¥<amount>`、`状态：<中文状态>`；筛选标签文案为 `全部`、`待处理`、`已支付`、`已取消`，离线文案为 `离线：显示缓存数据`，错误文案为 `加载失败`，空态文案为 `暂无订单`，重试按钮为 `重试`.

## 验收标准
平台标准：
1. 交付完整 Flutter 移动端跨端适配题，包含题面、初始 workspace、参考解、verifier、来源与授权说明。
2. 工程可独立启动并稳定复现；记录 SDK、依赖、访问条件和实际运行结果。
3. verifier 应覆盖功能与回归、正确性及适用的交互/性能检查，并有独立复核记录。当前人工工程师复核待完成，不能以自动测试或 AI 复核替代。
4. 不完整实现和规避测试的实现应失败；符合公开契约的不同实现应通过。
5. 来源可追溯，授权覆盖 AI 模型训练、评测与改写加工；不含生产数据、凭证、隐私或无权交付内容。

功能检查编号：
V1 成功加载后缓存与 API 返回订单逐字段一致（id、customer、amountCents、status）；V2 API 失败后返回缓存的同一组字段并标记 fromCache/offline；V3 无缓存时传播 API 错误；V4 窄屏显示列表且不显示详情 pane；V5 宽屏选中订单后详情的订单号、客户、金额、状态均与数据对象一致；V6 all/pending/paid/cancelled 的可见订单集合正确，且在宽窄屏 resize 后保持；V7 缓存回退时显示约定离线文案；V8 暂时失败后重试并显示订单；V9 空结果显示约定空态文案；V10 窄屏点选后详情四字段均与数据对象一致。

## 约束与运行
保留模块关系和已有行为；不得删除测试、绕过 verifier、把订单数据写死在 repository 或改变公开 Key。工作区运行 `flutter pub get --offline; flutter test`。完整验证由根目录 `run.ps1` 执行。SDK 约束为 `>=3.0.0 <4.0.0`，只依赖 Flutter SDK 自带 `flutter`/`flutter_test`，可离线运行。
