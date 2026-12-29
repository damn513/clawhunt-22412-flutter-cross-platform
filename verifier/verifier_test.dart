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
OrderRepository repo([OrderApi? api, OrderCache? cache]) =>
    OrderRepository(api:api ?? MockOrderApi(orders:data), cache:cache ?? InMemoryOrderCache());
Finder k(String s) => find.byKey(Key(s));
void yes(String s) => expect(k(s),findsOneWidget);
void no(String s) => expect(k(s),findsNothing);
Future<void> app(WidgetTester t, OrderRepository r, [double w=400]) async {
  t.view.physicalSize = Size(w,800);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.resetPhysicalSize);
  addTearDown(t.view.resetDevicePixelRatio);
  await t.pumpWidget(OrderApp(repository:r));
  await t.pumpAndSettle();
}

void main() {
  test('V1 successful load writes cache', () async {
    final c=InMemoryOrderCache(); await repo(null,c).load();
    expect((await c.read())?.length,3);
  });
  test('V2 failed API returns cached orders and flags offline', () async {
    final a=MockOrderApi(orders:data), r=repo(a); await r.load(); a.shouldFail=true;
    final x=await r.load();
    expect(x.orders.length,3); expect(x.fromCache && x.offline,true);
  });
  test('V3 no cache propagates API error', () =>
      expectLater(repo(MockOrderApi(shouldFail:true)).load(),throwsA(isA<Exception>())));
  testWidgets('V4 narrow layout has list and no detail pane',(t) async {
    await app(t,repo()); yes('order-list'); no('order-detail-pane');
  });
  testWidgets('V5 wide layout selects detail by key',(t) async {
    await app(t,repo(),900); yes('order-detail-pane');
    await t.tap(k('order-item-A2')); await t.pumpAndSettle();
    expect(find.text('订单号：A2'),findsOneWidget);
  });
  testWidgets('V6 filter survives resize and hides nonmatching item',(t) async {
    await app(t,repo()); await t.tap(k('order-filter-paid')); await t.pumpAndSettle();
    no('order-item-A1'); yes('order-item-A2');
    t.view.physicalSize=const Size(900,800); await t.pumpAndSettle();
    yes('order-detail-pane'); no('order-item-A1'); yes('order-item-A2');
  });
  testWidgets('V7 cache fallback shows offline badge',(t) async {
    final a=MockOrderApi(orders:data),r=repo(a); await r.load(); a.shouldFail=true;
    await app(t,r); yes('order-offline-badge');
  });
  testWidgets('V8 retry reloads after transient error',(t) async {
    final a=MockOrderApi(orders:data,shouldFail:true); await app(t,repo(a)); yes('order-error');
    a.shouldFail=false; await t.tap(k('order-retry')); await t.pumpAndSettle(); yes('order-list');
  });
  testWidgets('V9 empty result has empty state',(t) async {
    await app(t,repo(MockOrderApi(orders:const []))); yes('order-empty');
  });
  testWidgets('V10 narrow item opens declared detail text',(t) async {
    await app(t,repo()); await t.tap(k('order-item-A1')); await t.pumpAndSettle();
    expect(find.text('订单号：A1'),findsOneWidget);
  });
}
