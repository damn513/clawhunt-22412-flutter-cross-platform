// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'order_repository.dart';
export 'order_repository.dart';

void main()=>runApp(OrderApp(repository:OrderRepository(api:MockOrderApi(),cache:InMemoryOrderCache())));
class OrderApp extends StatelessWidget {
  const OrderApp({super.key,required this.repository});
  final OrderRepository repository;
  @override Widget build(BuildContext c)=>const MaterialApp(home:Scaffold(body:Text('订单看板')));
}
