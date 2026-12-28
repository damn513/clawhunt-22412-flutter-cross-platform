import 'models.dart';

abstract class OrderCache {
  Future<void> write(List<Order> orders);
  Future<List<Order>?> read();
}
class InMemoryOrderCache implements OrderCache {
  List<Order>? value;
  Future<void> write(List<Order> orders) async { value=List.of(orders); }
  Future<List<Order>?> read() async => value==null?null:List.of(value!);
}
