import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import 'orderlist_ds.dart';
import 'orderlist_state.dart';

class OrderListBloc extends BaseBloc {
  final _orderListDS = OrderListDs();

  final orderListState = PublishSubject<OrderListState>();

  void orderListDS(String status) {
    final result = _orderListDS.orderListDS(status)
        .map((data) => OrderListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return OrderListState.error(error);
    }).startWith(OrderListState.loading());
    result.listen((event) {
      if (event.isError()) {
        orderListState.add(OrderListState.error(
          event.error,
          orderListResponse: event.data,
        ));
      } else {
        orderListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    orderListState.close();
    super.dispose();
  }
}
