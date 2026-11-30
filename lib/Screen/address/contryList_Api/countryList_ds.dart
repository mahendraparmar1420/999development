import 'package:dio/dio.dart';
import '../../../base/rest_client.dart';
import 'countryList_response.dart';

class CountyListDs {
  Stream<List<CountyListResponse>>countyListDS() {
    return RestClient()
        .dio()
        .get(
      "https://999automotive.com.au/wp-json/wc/v3/data/countries?consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913",
      // "${RestConstants.productList}search=${search}&consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913",
      options: Options(headers: {
        "Content-Type": "application/json",
        // "Authorization": "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
      }),
    ).asStream()
        .map((response) {
      try{
        if (response.data != null) {
          print(response.data);
          var dynamicData = response.data as dynamic;
          List<CountyListResponse> countyList = List<CountyListResponse>.from(dynamicData.map((item) =>
              CountyListResponse.fromJson(item)));
          print("DecodeData--->${countyList.length}");
          return countyList;
          //  return [];
        }
        else {
          return [];
        }
      }catch(e){
        print("Erorrr---------->$e");
        return [];
      }
    });
  }
}

