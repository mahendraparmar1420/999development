import 'package:rxdart/rxdart.dart';
import '../../../../../base/base_bloc.dart';
import 'countryList_ds.dart';
import 'countryList_state.dart';

class CountyListBloc extends BaseBloc {
  final _CountyListDS = CountyListDs();

  final countyListState = PublishSubject<CountyListState>();

  void CountyListDS() {
    final result = _CountyListDS
        .countyListDS()
        .map((data) => CountyListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return CountyListState.error(error);
    }).startWith(CountyListState.loading());
    result.listen((event) {
      if (event.isError()) {
        countyListState.add(CountyListState.error(
          event.error,
          countyListResponse: event.data,
        ));
      } else {
        countyListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    countyListState.close();
    super.dispose();
  }
}
