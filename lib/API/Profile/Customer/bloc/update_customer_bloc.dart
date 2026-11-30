import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/API/Profile/Customer/ds/update_customer_ds.dart';
import 'package:treak_and_trail/API/Profile/Customer/entity/update_customer_request.dart';
import 'package:treak_and_trail/API/Profile/Customer/state/update_customer_state.dart';
import 'package:treak_and_trail/Base/base_bloc.dart';

class UpdateCustomerBloc extends BaseBloc{
  final _updateCustomerDs=UpdateCustomerDs();

  final updateCustomerState=PublishSubject<UpdateCustomerState>();

  void updateCustomerDs({required String id,required UpdateProfileRequest updateCustomerRequest}){
    final result=_updateCustomerDs.customerUpdateDs(id: id, updateCustomerRequest: updateCustomerRequest)
        .map((data) => UpdateCustomerState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
          return UpdateCustomerState.error(error);
    }).startWith(UpdateCustomerState.loading());
    result.listen((event) {
      if(event.isError()){
        return updateCustomerState.add(UpdateCustomerState.error(event.error,updateCustomerResponse: event.data));
      }
      else{
        return updateCustomerState.add(event);
      }
    });
  }
  @override
  void dispose(){
    super.dispose();
    updateCustomerState.close();
  }
}