import 'models.dart';
import 'order_api.dart';
import 'order_cache.dart';
export 'models.dart';
export 'order_api.dart';
export 'order_cache.dart';

class OrderLoadResult {
  const OrderLoadResult(this.orders,{this.fromCache=false,this.offline=false});
  final List<Order> orders;
  final bool fromCache,offline;
}

class OrderRepository {
  const OrderRepository({required this.api,required this.cache});
  final OrderApi api;
  final OrderCache cache;

  Future<OrderLoadResult> load({bool forceRefresh=false}) async {
    try {
      final fresh = await api.fetchOrders();
      await cache.write(fresh);
      return OrderLoadResult(fresh);
    } on Object catch (error, stack) {
      final cached = await cache.read();
      if (cached == null) Error.throwWithStackTrace(error, stack);
      return OrderLoadResult(cached, fromCache:true, offline:true);
    }
  }
}
