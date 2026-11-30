import 'package:rxdart/rxdart.dart';
import '../../../../../base/base_bloc.dart';
import '../ds/couponsList_ds.dart';
import '../state/couponsList_state.dart';


class CouponsListBloc extends BaseBloc {
  final _CouponsListDS = CouponsListDs();

  final couponsListState = PublishSubject<CouponsListState>();

  void CouponsListDS() {
    final result = _CouponsListDS
        .couponsListDS()
        .map((data) => CouponsListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return CouponsListState.error(error);
    }).startWith(CouponsListState.loading());
    result.listen((event) {
      if (event.isError()) {
        couponsListState.add(CouponsListState.error(
          event.error,
          couponsListResponse: event.data,
        ));
      } else {
        couponsListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    couponsListState.close();
    super.dispose();
  }
}
