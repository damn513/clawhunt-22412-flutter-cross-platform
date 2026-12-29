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
      final x=await api.fetchOrders();
      await cache.write(x);
      return OrderLoadResult(x);
    } catch (_) {
      final x=await cache.read();
      if(x==null)rethrow;
      return OrderLoadResult(x,fromCache:true,offline:true);
    }
  }
}
