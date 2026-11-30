import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/Base/base_bloc.dart';
import 'package:treak_and_trail/Screen/order/Create_order/create_order_ds.dart';
import 'package:treak_and_trail/Screen/order/Create_order/create_order_resquest.dart';
import 'package:treak_and_trail/Screen/order/Create_order/create_order_state.dart';

class CreateOrderBloc extends BaseBloc{
  final _createOrderDs= CreateOrderDs();
  final createOrderState=PublishSubject<CreateOrderState>();


  void craeteOrderDs({required CreateOrderRequest createOrderRequest}){
    final result= _createOrderDs.createOrderDs(createOrderRequest:createOrderRequest).map((data) => CreateOrderState.completed(data))
        .onErrorReturnWith((error, stackTrace){
          return CreateOrderState.error(error);
    }

    ).startWith(CreateOrderState.loading());
    result.listen((event) {
      if(event.isError()){
        createOrderState.add(CreateOrderState.error(event.error,createOrderResponse: event.data));
      }
      else{
        createOrderState.add(event);
      }
    });
  }
}