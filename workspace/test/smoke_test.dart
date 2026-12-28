import 'package:flutter_test/flutter_test.dart';
import 'package:order_cross_platform/main.dart';

void main()=>testWidgets('startup',(t)async{
  final r=OrderRepository(api:MockOrderApi(),cache:InMemoryOrderCache());
  await t.pumpWidget(OrderApp(repository:r));
  expect(find.text('订单看板'),findsOneWidget);
});
