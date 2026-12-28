# Flutter 跨端订单看板
实现订单加载、缓存回退、筛选、详情、重试、空态。失败有缓存返回并标 `fromCache/offline`，无缓存抛错；禁止写死数据/删测。

契约：Order字段id/customer/amountCents/status；OrderStatus pending/paid/cancelled；OrderApi.fetchOrders；OrderCache.read/write；OrderRepository.load(forceRefresh)；OrderApp(repository)。

`<600` logical px 列表/详情页；`>=600` 列表/pane；resize 保留筛选。Keys: order-list, order-detail-pane, order-offline-badge, order-error, order-retry, order-empty, order-filter-{all,pending,paid,cancelled}, order-item-<id>.

`flutter pub get && flutter test`；初始 smoke 过。
