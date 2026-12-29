// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'order_repository.dart';
export 'order_repository.dart';

void main()=>runApp(OrderApp(repository:OrderRepository(
  api:MockOrderApi(),cache:InMemoryOrderCache())));

class OrderApp extends StatefulWidget {
  const OrderApp({super.key,required this.repository});
  final OrderRepository repository;
  @override State<OrderApp> createState()=>_State();
}

class _State extends State<OrderApp> {
  late Future<OrderLoadResult> future;
  OrderStatus? filter;
  String? selected;
  @override void initState(){super.initState();future=widget.repository.load(forceRefresh:true);}
  void retry()=>setState((){future=widget.repository.load(forceRefresh:true);});

  @override
  Widget build(BuildContext c)=>MaterialApp(home:Scaffold(
    appBar:AppBar(title:const Text('订单看板')),
    body:LayoutBuilder(builder:(c,b)=>FutureBuilder<OrderLoadResult>(
      future:future,builder:(c,s){
        if(s.connectionState!=ConnectionState.done)return const Center(child:CircularProgressIndicator());
        if(s.hasError)return Center(child:Column(mainAxisSize:MainAxisSize.min,children:[
          const Text('加载失败',key:Key('order-error')),
          TextButton(key:const Key('order-retry'),onPressed:retry,child:const Text('重试')),
        ]));
        final r=s.data!;
        final wide=b.maxWidth>=600;
        final list=r.orders.where((o)=>filter==null||o.status==filter).toList();
        final chosen=list.where((o)=>o.id==selected).firstOrNull??(list.isEmpty?null:list.first);
        return Column(children:[
          if(r.offline)const Text('离线：显示缓存数据',key:Key('order-offline-badge')),
          Wrap(spacing:6,children:[
            for(final s in <OrderStatus?>[null,...OrderStatus.values])
              ChoiceChip(key:Key('order-filter-${s?.name??'all'}'),
                label:Text(s==null?'全部':status(s)),selected:filter==s,
                onSelected:(_)=>setState(()=>filter=s)),
          ]),
          Expanded(child:buildContent(c,wide,list,chosen)),
        ]);
      },
    )),
  ));

  Widget buildContent(BuildContext c,bool wide,List<Order> list,Order? chosen){
    final items=list.isEmpty?const Center(child:Text('暂无订单',key:Key('order-empty'))):
      ListView.builder(
        key:const Key('order-list'),
        itemCount:list.length,
        itemBuilder:(context,index){
          final o=list[index];
          return ListTile(
            key:Key('order-item-${o.id}'),selected:wide&&chosen?.id==o.id,
            title:Text(o.customer),subtitle:Text('${o.id} · ${status(o.status)}'),
            trailing:Text('¥${(o.amountCents/100).toStringAsFixed(2)}'),
            onTap:()=>wide?setState(()=>selected=o.id):
              Navigator.push(c,MaterialPageRoute<void>(builder:(_)=>Scaffold(
                appBar:AppBar(title:Text('订单 ${o.id}')),body:detail(o)))),
          );
        },
      );
    if(!wide)return items;
    return Row(children:[Expanded(child:items),const VerticalDivider(width:1),
      Expanded(child:Container(key:const Key('order-detail-pane'),padding:const EdgeInsets.all(16),
        child:chosen==null?const Text('请选择订单'):detail(chosen)))]);
  }
}

String status(OrderStatus s)=>['待处理','已支付','已取消'][s.index];
Widget detail(Order o)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
  Text('订单号：${o.id}'),Text('客户：${o.customer}'),Text('金额：¥${(o.amountCents/100).toStringAsFixed(2)}'),Text('状态：${status(o.status)}')]);
