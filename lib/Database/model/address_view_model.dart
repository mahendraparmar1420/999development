import 'package:treak_and_trail/data/local/database_manager.dart';

class AddressViewModel{
  int? id;
  String? firstName;
  String? lastName;
  String? mobileNumber;
  String? emailAddress;
  String? city;
  String? apartment;
  String? block;
  String? streetName;
  String? zipcode;
  String? stateCode;
  String? stateName;

  AddressViewModel(
      {
        this.id,
         this.firstName,
         this.lastName,
         this.mobileNumber,
         this.emailAddress,
        this.city,
        this.apartment,
        this.block,
        this.streetName,
        this.zipcode,
        this.stateCode,
        this.stateName,
      });

  AddressViewModel.fromDBMap(Map<String, dynamic> map){
    id = map[DatabaseManager.columAddressId];
    firstName = map[DatabaseManager.columFirstName];
    lastName =  map[DatabaseManager.columLastName];
    mobileNumber =  map[DatabaseManager.columMobileNumber];
    emailAddress =  map[DatabaseManager.columEmailAddress];
    city = map[DatabaseManager.columCity];
    apartment =  map[DatabaseManager.columApartment];
    block =  map[DatabaseManager.columBlock];
    streetName =  map[DatabaseManager.columStreetName];
    zipcode =  map[DatabaseManager.columZipcode];
    stateCode =  map[DatabaseManager.columStateCode];
    stateName =  map[DatabaseManager.columStateName];
  }

  Map<String, dynamic> toDb(){
    final Map<String,dynamic> data = <String,dynamic>{};
    data[DatabaseManager.columAddressId] = id;
    data[DatabaseManager.columFirstName] = firstName;
    data[DatabaseManager.columLastName] = lastName;
    data[DatabaseManager.columMobileNumber] = mobileNumber;
    data[DatabaseManager.columEmailAddress] = emailAddress;
    data[DatabaseManager.columCity] = city;
    data[DatabaseManager.columApartment] = apartment;
    data[DatabaseManager.columBlock] = block;
    data[DatabaseManager.columStreetName] = streetName;
    data[DatabaseManager.columZipcode] = zipcode;
    data[DatabaseManager.columStateCode] = stateCode;
    data[DatabaseManager.columStateName] = stateName;
    return data;
  }
}