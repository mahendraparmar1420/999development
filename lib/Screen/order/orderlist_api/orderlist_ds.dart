import 'package:dio/dio.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';
import '../../../Constraints/get_user_data.dart';
import '../../../base/rest_client.dart';
import 'orderlist_response.dart';

class OrderListDs {
  Stream<List<OrderListResponse>>orderListDS(String status) {
    return RestClient()
        .dio()
        .get(
      "${RestConstants.baseURL}orders?customer=${int.parse(getUserId())}&status=${status}&consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913",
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
          List<OrderListResponse> orderList = List<OrderListResponse>.from(dynamicData.map((item) =>
              OrderListResponse.fromJson(item)));
          print("DecodeData--->${orderList.length}");
          return orderList;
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

