import 'models.dart';

abstract class OrderApi { Future<List<Order>> fetchOrders(); }
class MockOrderApi implements OrderApi {
  MockOrderApi({List<Order>? orders,this.shouldFail=false}):orders=orders??seedOrders;
  List<Order> orders;
  bool shouldFail;
  Future<List<Order>> fetchOrders() async {
    if(shouldFail)throw Exception('api offline'); return List.of(orders);
  }
}

const seedOrders = <Order>[
  Order(id:'A1',customer:'北辰咖啡',amountCents:12800,status:OrderStatus.pending),
  Order(id:'A2',customer:'青禾书店',amountCents:4590,status:OrderStatus.paid),
  Order(id:'A3',customer:'远山工作室',amountCents:7600,status:OrderStatus.cancelled),
];
