import 'models.dart';
import 'order_api.dart';
import 'order_cache.dart';
import 'order_repository_base.dart' as contract;

export 'order_repository_base.dart' show OrderLoadResult;
export 'models.dart';
export 'order_api.dart';
export 'order_cache.dart';

class OrderRepository extends contract.OrderRepository {
  OrderRepository({required super.api, required super.cache});
  @override
  Future<contract.OrderLoadResult> load({bool forceRefresh = false}) async {
    late final List<Order> fresh;
    try {
      fresh = await api.fetchOrders();
    } catch (error, stack) {
      final snapshot = await cache.read();
      if (snapshot == null) Error.throwWithStackTrace(error, stack);
      return contract.OrderLoadResult(snapshot, fromCache: true, offline: true);
    }
    await cache.write(fresh);
    return contract.OrderLoadResult(fresh);
  }
}
