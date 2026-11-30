import 'package:rxdart/rxdart.dart';

import '../../../Base/base_bloc.dart';
import '../ds/order_detail_ds.dart';
import '../state/order_detail_state.dart';


class OrderDetailBloc extends BaseBloc{
  final _orderDetailDs=OrderDetailDs();
  final orderDetailState=PublishSubject<OrderDetailState>();

  void orderDetailDs(String id){
    final result=_orderDetailDs
        .orderDetailDs(id:id).map((data) => OrderDetailState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
          return OrderDetailState.error(error);
    }).startWith(OrderDetailState.loading());
    result.listen((event) {
      if(event.isError()){
        return orderDetailState.add(OrderDetailState.error(event.error,orderDetailResponse: event.data));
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