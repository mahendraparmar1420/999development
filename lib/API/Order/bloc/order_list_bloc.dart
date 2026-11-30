/// File Name : order_list_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 29-Dec-2023
/// Purpose : Order List Bloc

import 'package:rxdart/rxdart.dart';

import '../../../Base/base_bloc.dart';
import '../ds/order_list_ds.dart';
import '../entity/order_list_request.dart';
import '../state/order_list_state.dart';

class OrderListBloc extends BaseBloc {
  final _orderListDS = OrderListDs();
  final orderState = PublishSubject<OrderListState>();

  void orderListDS({required OrderListRequest orderListRequest}) {
    final result = _orderListDS
        .orderDs(orderListRequest: orderListRequest)
        .map((data) => OrderListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return OrderListState.error(error);
    }).startWith(OrderListState.loading());
    result.listen((event) {
      if (event.isError()) {
        orderState.add(OrderListState.error(event.error, orderListResponse: event.data));
      } else {
        orderState.add(event);
      }
    });
  }

  @override
  void dispose() {
    orderState.close();
    super.dispose();
  }
}
