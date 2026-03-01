import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../helper/PreferenceHelper.dart';
import '../models/ServiceResponse.dart';
import '../utils/common_http.dart';

class ServiceController extends GetxController {
  var serviceList = <ServiceResponse>[].obs;
  bool isDataLoaded = true;

  Future<List<ServiceResponse>> getServiceListApi() async {
    progressDataLoading(false);
    String eventId =  PreferenceHelper().getEventId();
    http.Response response = await HttpApi.getApi(apiUrl: "quotation/services/${eventId}" );
    print(response.statusCode);

    if (response.statusCode == 200) {
      var responseData = json.decode(response.body);
      List<dynamic> data = responseData['data']; // Extract the 'data' key
      serviceList.value = data.map((json) => ServiceResponse.fromJson(json)).toList();
      isDataLoaded = true;
      update();
      return serviceList;
    } else {
      throw response.body;
    }
  }

  void progressDataLoading(bool isProgress) {
    isDataLoaded = isProgress;
    update();
  }
}
