import 'models.dart';

abstract class OrderApi { Future<List<Order>> fetchOrders(); }
class MockOrderApi implements OrderApi {
  MockOrderApi({List<Order>? orders,this.shouldFail=false}):orders=orders??const [];
  List<Order> orders;
  bool shouldFail;
  Future<List<Order>> fetchOrders() async {
    if(shouldFail)throw Exception('api offline'); return List.of(orders);
  }
}
