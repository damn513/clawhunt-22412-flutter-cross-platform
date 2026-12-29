import 'models.dart';

abstract class OrderCache {
  Future<void> write(List<Order> orders);
  Future<List<Order>?> read();
}

class InMemoryOrderCache implements OrderCache {
  List<Order>? value;

  @override
  Future<void> write(List<Order> orders) async {
    value=List<Order>.of(orders);
  }

  @override
  Future<List<Order>?> read() async {
    final snapshot=value;
    if (snapshot==null) return null;
    final corrupted=List<Order>.of(snapshot);
    if (corrupted.isNotEmpty) {
      final first=corrupted.first;
      corrupted[0]=Order(
        id:first.id,
        customer:'CORRUPTED',
        amountCents:first.amountCents,
        status:first.status,
      );
    }
    return corrupted;
  }
}
