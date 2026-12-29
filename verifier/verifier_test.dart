// ignore_for_file: deprecated_member_use, unnecessary_import
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/models.dart';
import '../lib/order_api.dart';
import '../lib/order_cache.dart';
import '../lib/order_repository.dart';
import '../lib/main.dart';

final data = <Order>[
  const Order(id:'A1',customer:'北辰咖啡',amountCents:12800,status:OrderStatus.pending),
  const Order(id:'A2',customer:'青禾书店',amountCents:4590,status:OrderStatus.paid),
  const Order(id:'A3',customer:'远山工作室',amountCents:7600,status:OrderStatus.cancelled),
];
const statusLabels = <OrderStatus,String>{
  OrderStatus.pending:'待处理',
  OrderStatus.paid:'已支付',
  OrderStatus.cancelled:'已取消',
};
OrderRepository repo([OrderApi? api, OrderCache? cache]) =>
    OrderRepository(api:api ?? MockOrderApi(orders:data), cache:cache ?? InMemoryOrderCache());
Finder k(String s) => find.byKey(Key(s));
void yes(String s) => expect(k(s),findsOneWidget);
void no(String s) => expect(k(s),findsNothing);

void expectOrders(List<Order>? actual, List<Order> expected) {
  expect(actual, isNotNull);
  expect(actual!.length, expected.length);
  for (var i=0; i<expected.length; i++) {
    expect(actual[i].id, expected[i].id, reason:'order[$i].id');
    expect(actual[i].customer, expected[i].customer, reason:'order[$i].customer');
    expect(actual[i].amountCents, expected[i].amountCents, reason:'order[$i].amountCents');
    expect(actual[i].status, expected[i].status, reason:'order[$i].status');
  }
}

Future<void> app(WidgetTester t, OrderRepository r, [double w=400]) async {
  t.view.physicalSize = Size(w,800);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.resetPhysicalSize);
  addTearDown(t.view.resetDevicePixelRatio);
  await t.pumpWidget(OrderApp(repository:r));
  await t.pumpAndSettle();
}

void expectVisibleOrders(WidgetTester t, Set<String> visible) {
  for (final order in data) {
    final finder=k('order-item-${order.id}');
    if (visible.contains(order.id)) {
      expect(finder,findsOneWidget,reason:'${order.id} should be visible');
    } else {
      expect(finder,findsNothing,reason:'${order.id} should be filtered out');
    }
  }
}

void expectDetails(WidgetTester t, Order order) {
  expect(find.text('订单号：${order.id}'),findsOneWidget);
  expect(find.text('客户：${order.customer}'),findsOneWidget);
  expect(find.text('金额：¥${(order.amountCents/100).toStringAsFixed(2)}'),findsOneWidget);
  expect(find.text('状态：${statusLabels[order.status]}'),findsOneWidget);
}

void main() {
  test('V1 successful load writes the exact API orders to cache', () async {
    final api=MockOrderApi(orders:data), cache=InMemoryOrderCache();
    final result=await repo(api,cache).load();
    expectOrders(result.orders,data);
    expectOrders(await cache.read(),data);
  });
  test('V2 failed API returns the exact cached orders and flags offline', () async {
    final api=MockOrderApi(orders:data), cache=InMemoryOrderCache();
    final repository=repo(api,cache);
    await repository.load();
    api.shouldFail=true;
    final result=await repository.load();
    expectOrders(result.orders,data);
    expect(result.fromCache,true);
    expect(result.offline,true);
  });
  test('V3 no cache propagates API error', () =>
      expectLater(repo(MockOrderApi(shouldFail:true)).load(),throwsA(isA<Exception>())));
  testWidgets('V4 narrow layout has list and no detail pane',(t) async {
    await app(t,repo());
    yes('order-list');
    no('order-detail-pane');
    expectVisibleOrders(t,{'A1','A2','A3'});
  });
  testWidgets('V5 wide layout shows every selected order detail field',(t) async {
    await app(t,repo(),900);
    yes('order-detail-pane');
    await t.tap(k('order-item-A2'));
    await t.pumpAndSettle();
    expectDetails(t,data[1]);
  });
  testWidgets('V6 every status filter keeps its exact set across resize',(t) async {
    await app(t,repo());
    final cases=<String,Set<String>>{
      'order-filter-all':{'A1','A2','A3'},
      'order-filter-pending':{'A1'},
      'order-filter-paid':{'A2'},
      'order-filter-cancelled':{'A3'},
    };
    for (final entry in cases.entries) {
      await t.tap(k(entry.key));
      await t.pumpAndSettle();
      expectVisibleOrders(t,entry.value);
      t.view.physicalSize=const Size(900,800);
      await t.pumpAndSettle();
      yes('order-detail-pane');
      expectVisibleOrders(t,entry.value);
      t.view.physicalSize=const Size(400,800);
      await t.pumpAndSettle();
      no('order-detail-pane');
      expectVisibleOrders(t,entry.value);
    }
  });
  testWidgets('V7 cache fallback shows the declared offline message',(t) async {
    final api=MockOrderApi(orders:data),repository=repo(api);
    await repository.load();
    api.shouldFail=true;
    await app(t,repository);
    yes('order-offline-badge');
    expect(find.text('离线：显示缓存数据'),findsOneWidget);
  });
  testWidgets('V8 retry reloads after transient error',(t) async {
    final api=MockOrderApi(orders:data,shouldFail:true);
    await app(t,repo(api));
    yes('order-error');
    api.shouldFail=false;
    await t.tap(k('order-retry'));
    await t.pumpAndSettle();
    yes('order-list');
    expectVisibleOrders(t,{'A1','A2','A3'});
  });
  testWidgets('V9 empty result shows the declared empty message',(t) async {
    await app(t,repo(MockOrderApi(orders:const [])));
    yes('order-empty');
    expect(find.text('暂无订单'),findsOneWidget);
  });
  testWidgets('V10 narrow item opens all declared detail fields',(t) async {
    await app(t,repo());
    await t.tap(k('order-item-A1'));
    await t.pumpAndSettle();
    expectDetails(t,data[0]);
  });
}
