//
// import '../../../base/base_bloc.dart';
// import 'newProduct_ds.dart';
// import 'newProduct_state.dart';
// import 'package:rxdart/rxdart.dart';
//
//
// class NewProductBloc extends BaseBloc {
//   final _NewProductDS = NewProductDs();
//
//
//   final newProductState = PublishSubject<NewProductState>();
//
//   void NewProductDS() {
//     final result = _NewProductDS
//         .newProductDS()
//         .map((data) => NewProductState.completed(data))
//         .onErrorReturnWith((error, stackTrace) {
//       return NewProductState.error(error);
//     }).startWith(NewProductState.loading());
//     result.listen((event) {
//       if (event.isError()) {
//         newProductState.add(NewProductState.error(
//           event.error,
//           newProductResponse: event.data,
//         ));
//       } else {
//         newProductState.add(event);
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     newProductState.close();
//     super.dispose();
//   }
// }
