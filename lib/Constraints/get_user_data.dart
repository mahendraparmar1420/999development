import 'package:treak_and_trail/Constraints/shared_prefrence_constraint.dart';
import 'package:treak_and_trail/main.dart';

getId(){
  String id=SharedPref.localStorage.getString(SharedPrefConstraint.wpUserId)==null
      ?""
      :SharedPref.localStorage.getString(SharedPrefConstraint.wpUserId).toString();
  return id;
}

getCookie(){
  String cookie=SharedPref.localStorage.getString(SharedPrefConstraint.cookie)==null?"":
      SharedPref.localStorage.getString(SharedPrefConstraint.cookie).toString();
  return cookie;
}

getUserId(){
  String cookie=SharedPref.localStorage.getString(SharedPrefConstraint.userId)==null?"":
  SharedPref.localStorage.getString(SharedPrefConstraint.userId).toString();
  return cookie;
}