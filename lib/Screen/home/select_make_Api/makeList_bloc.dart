import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import 'makeList_ds.dart';
import 'makeList_state.dart';

class MakeListBloc extends BaseBloc {
  final _MakeListDS = MakeListDs();

  final makeListState = PublishSubject<MakeListState>();

  void MakeListDS(String slug) {
    final result = _MakeListDS.makeListDS(slug)
        .map((data) => MakeListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return MakeListState.error(error);
    }).startWith(MakeListState.loading());
    result.listen((event) {
      if (event.isError()) {
        makeListState.add(MakeListState.error(
          event.error,
          makeListResponse: event.data,
        ));
      } else {
        makeListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    makeListState.close();
    super.dispose();
  }
}
