import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:order_cross_platform/main.dart';

Order item(String id,OrderStatus s)=>Order(id:id,customer:id,amountCents:100,status:s);
final ds=[item('A1',OrderStatus.paid),item('A2',OrderStatus.pending),
  item('A3',OrderStatus.cancelled)];
OrderRepository repo([MockOrderApi? a,OrderCache? c])=>
  OrderRepository(api:a??MockOrderApi(orders:ds),cache:c??InMemoryOrderCache());
Finder k(String s)=>find.byKey(Key(s));
void one(String s)=>expect(k(s),findsOneWidget);
void none(String s)=>expect(k(s),findsNothing);
Future<void> show(WidgetTester t,OrderRepository r,[double width=400])async{
  t.view.physicalSize=Size(width,800);t.view.devicePixelRatio=1;
  addTearDown(t.view.resetPhysicalSize);addTearDown(t.view.resetDevicePixelRatio);
  await t.pumpWidget(OrderApp(repository:r));await t.pumpAndSettle();
}
void main(){
  test('V1',()async{
    final c=InMemoryOrderCache();await repo(null,c).load();expect((await c.read())?.length,3);
  });
  test('V2',()async{
    final a=MockOrderApi(orders:ds),r=repo(a);await r.load();a.shouldFail=true;
    final x=await r.load();expect(x.orders.length,3);expect(x.fromCache&&x.offline,true);
  });
  test('V3',()async=>
    expectLater(repo(MockOrderApi(shouldFail:true)).load(),throwsA(isA<Exception>())));
  testWidgets('V4',(t)async{
    await show(t,repo());one('order-list');none('order-detail-pane');
  });
  testWidgets('V5',(t)async{
    await show(t,repo(),900);one('order-detail-pane');
    await t.tap(k('order-item-A2'));await t.pumpAndSettle();
    expect(find.text('订单号：A2'),findsOneWidget);
  });
  testWidgets('V6',(t)async{
    await show(t,repo());await t.tap(k('order-filter-paid'));await t.pumpAndSettle();
    none('order-item-A2');t.view.physicalSize=const Size(900,800);
    await t.pumpAndSettle();one('order-detail-pane');none('order-item-A2');
  });
  testWidgets('V7',(t)async{
    final a=MockOrderApi(orders:ds),r=repo(a);await r.load();a.shouldFail=true;
    await show(t,r);one('order-offline-badge');
  });
  testWidgets('V8',(t)async{
    final a=MockOrderApi(orders:ds,shouldFail:true);await show(t,repo(a));
    one('order-error');a.shouldFail=false;
    await t.tap(k('order-retry'));await t.pumpAndSettle();one('order-list');
  });
  testWidgets('V9',(t)async{
    await show(t,repo(MockOrderApi()));one('order-empty');
  });
  testWidgets('V10',(t)async{
    await show(t,repo());await t.tap(k('order-item-A1'));await t.pumpAndSettle();
    expect(find.text('订单号：A1'),findsOneWidget);
  });
}
