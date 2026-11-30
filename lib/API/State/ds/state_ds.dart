import 'package:dio/dio.dart';
import 'package:treak_and_trail/API/State/entity/state_response.dart';
import 'package:treak_and_trail/Base/rest_client.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';

class StateDS {
  Stream<StateResponse> stateDS() {
    return RestClient()
        .dio()
        .get("${RestConstants.appURL}${RestConstants.state}",
            options: Options(
                headers: {"Content-Type": "application/json", "Accept": "*/*"}),
            queryParameters: {
              "consumer_key": RestConstants.consumerKey,
              "consumer_secret": RestConstants.consumerSecret
            })
        .asStream()
        .map((response) {
          // if (response.data is List<dynamic>) {
          Map<String, dynamic> map = {
            "code": "200",
            "stateList": response.data
          };
          return StateResponse.fromJson(map);
        });
  }
}
