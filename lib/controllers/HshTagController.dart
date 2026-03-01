import 'dart:convert';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ssps_gallery/models/HashTagSuggestionResponse.dart';
import '../utils/common_http.dart';

class EventController extends GetxController {
  late HashTagSuggestionResponse hashTagSuggestionResponse;
  bool isLoading = true;

  Future<HashTagSuggestionResponse> getEventApi() async {
    progressDataLoading(true);

    http.Response response = await HttpApi.getApi(
      apiUrl: "getHastagList/",
    );

    if (response.statusCode == 200) {
      hashTagSuggestionResponse = HashTagSuggestionResponse.fromJson(json.decode(response.body));
      progressDataLoading(false);
      return hashTagSuggestionResponse;
    } else {
      progressDataLoading(false);
      throw Fluttertoast.showToast(msg: "Something went wrong");
    }
  }

  void progressDataLoading(bool isProgress) {
    isLoading = isProgress;
    update();
  }
}
