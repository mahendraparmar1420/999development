import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/Screen/payment/paymentList_Api/paymentGatewayList_ds.dart';
import 'package:treak_and_trail/Screen/payment/paymentList_Api/paymentGatewayList_state.dart';
import '../../../../../base/base_bloc.dart';

class PaymentMethodListBloc extends BaseBloc {
  final _PaymentMethodListDS = PaymentMethodListDs();

  final paymentMethodListState = PublishSubject<PaymentMethodListState>();

  void PaymentMethodListDS() {
    final result = _PaymentMethodListDS
        .paymentMethodListDS()
        .map((data) => PaymentMethodListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return PaymentMethodListState.error(error);
    }).startWith(PaymentMethodListState.loading());
    result.listen((event) {
      if (event.isError()) {
        paymentMethodListState.add(PaymentMethodListState.error(
          event.error,
          paymentMethodListResponse: event.data,
        ));
      } else {
        paymentMethodListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    paymentMethodListState.close();
    super.dispose();
  }
}
