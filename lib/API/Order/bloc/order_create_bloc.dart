import 'package:rxdart/rxdart.dart';

import '../../../Base/base_bloc.dart';
import '../ds/order_create_ds.dart';
import '../entity/order_create_request.dart';
import '../state/order_create_state.dart';


class OrderCreateBloc extends BaseBloc{
  final _orderDetailDs=OrderCreateDS();
  final orderDetailState=PublishSubject<OrderCreateState>();

  void orderDetailDs({required OrderRequest orderRequest}){
    final result=_orderDetailDs
        .orderCreateDS(orderRequest: orderRequest).map((data) => OrderCreateState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return OrderCreateState.error(error);
    }).startWith(OrderCreateState.loading());
    result.listen((event) {
      if(event.isError()){
        return orderDetailState.add(OrderCreateState.error(event.error,orderCreateResponse:  event.data));
      }
      else{
        return orderDetailState.add(event);
      }
    });
  }

  @override
  void dispose(){
    orderDetailState.close();
    super.dispose();
  }
}