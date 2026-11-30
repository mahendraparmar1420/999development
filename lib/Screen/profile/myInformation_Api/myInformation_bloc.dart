import '../../../base/base_bloc.dart';
import '../updateProfile_Api/updateProfile_response.dart';
import 'myInformation_ds.dart';
import 'myInformation_state.dart';
import 'package:rxdart/rxdart.dart';


class MyInformationBloc extends BaseBloc {
  final _MyInformationDS = MyInformationDs();

  final myInformationState = PublishSubject<MyInformationState>();
  List<UpdateProfileResponse> relatedProducts = []; // Added relatedProducts list

  void MyInformationDS() {
    final result = _MyInformationDS
        .myInformationDS()
        .map((data) => MyInformationState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return MyInformationState.error(error);
    }).startWith(MyInformationState.loading());
    result.listen((event) {
      if (event.isError()) {
        myInformationState.add(MyInformationState.error(
          event.error,
          updateProfileResponse: event.data,
        ));
      } else {
        myInformationState.add(event);
        // Add the fetched product detail to relatedProducts
        relatedProducts.add(event.data!);
      }
    });
  }

  @override
  void dispose() {
    myInformationState.close();
    super.dispose();
  }
}
