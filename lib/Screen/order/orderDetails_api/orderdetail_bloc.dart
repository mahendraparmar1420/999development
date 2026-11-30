import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/Screen/order/orderDetails_api/orderdetail_ds.dart';
import 'package:treak_and_trail/Screen/order/orderDetails_api/orderdetail_state.dart';
import '../../../../../base/base_bloc.dart';

class OrderDetailBloc extends BaseBloc {
  final _OrderDetailDS = OrderDetailDs();

  final orderDetailState = PublishSubject<OrderDetailState>();

  void OrderDetailDS(String OrderId) {
    final result = _OrderDetailDS
        .orderDetailDS(OrderId)
        .map((data) => OrderDetailState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return OrderDetailState.error(error);
    }).startWith(OrderDetailState.loading());
    result.listen((event) {
      if (event.isError()) {
        orderDetailState.add(OrderDetailState.error(
          event.error,
          orderDetailsResponse: event.data,
        ));
      } else {
        orderDetailState.add(event);
      }
    });
  }

  @override
  void dispose() {
    orderDetailState.close();
    super.dispose();
  }
}
