import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/Screen/address/shippingMethodApi/shippingList_ds.dart';
import 'package:treak_and_trail/Screen/address/shippingMethodApi/shippingList_state.dart';

import '../../../../../base/base_bloc.dart';

class ShippingListBloc extends BaseBloc {
  final _shippingListDS = ShippingListDs();

  final shippingListState = PublishSubject<ShippingListState>();

  void shippingListDS() {
    final result = _shippingListDS
        .shippingListDS()
        .map((data) => ShippingListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ShippingListState.error(error);
    }).startWith(ShippingListState.loading());
    result.listen((event) {
      if (event.isError()) {
        shippingListState.add(ShippingListState.error(
          event.error,
          shippingListResponse: event.data,
        ));
      } else {
        shippingListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    shippingListState.close();
    super.dispose();
  }
}
