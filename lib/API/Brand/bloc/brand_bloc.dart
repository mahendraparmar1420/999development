/// File Name : brand_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Brand Bloc

import 'package:rxdart/rxdart.dart';

import '../../../Base/base_bloc.dart';
import '../ds/brand_ds.dart';
import '../state/brand_state.dart';

class BrandsBloc extends BaseBloc {
  final _brandDS = BrandDS();
  final brandState = PublishSubject<BrandState>();

  void categoryDs() {
    final result = _brandDS
        .categoryDs()
        .map((data) => BrandState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return BrandState.error(error);
    }).startWith(BrandState.loading());
    result.listen((event) {
      if (event.isError()) {
        brandState
            .add(BrandState.error(event.error, brandListResponse: event.data));
      } else {
        brandState.add(event);
      }
    });
  }

  @override
  void dispose() {
    brandState.close();
    super.dispose();
  }
}
