/// File Name : product_list_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Product List Bloc

import 'package:rxdart/rxdart.dart';

import '../../../Base/base_bloc.dart';
import '../ds/create_user_ds.dart';
import '../entity/create_user_request.dart';
import '../state/create_user_state.dart';

class CreateUserBloc extends BaseBloc {
  final _createUserDs = CreateUserDs();
  final createUserState = PublishSubject<CreateUserState>();

  void createUserDs({required CreateUserRequest createUserRequest}) {
     try{
       final result = _createUserDs
           .createUserDs(createUserRequest: createUserRequest)
           ?.map((data){
         return  CreateUserState.completed(data);
       }).onErrorReturnWith((error, stackTrace) {
         return CreateUserState.error(error);
       }).startWith(CreateUserState.loading());
       result?.listen((event) {
         if (event.isError()) {
           createUserState.add(CreateUserState.error(event.error, createUserResponse: event.data));
         } else {
           createUserState.add(event);
         }
       });
     }catch(e){
       print("Exception--------------------------->${e.toString()}");
     }
  }

  @override
  void dispose() {
    createUserState.close();
    super.dispose();
  }
}
