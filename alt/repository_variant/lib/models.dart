enum OrderStatus { pending,paid,cancelled }
class Order {
  const Order({required this.id,required this.customer,
    required this.amountCents,required this.status});
  final String id,customer;
  final int amountCents;
  final OrderStatus status;
}
