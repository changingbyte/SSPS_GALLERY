import 'dart:convert';

import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/models/EventDetailsResponse.dart';
import 'package:ssps_gallery/utils/Strings.dart';
import 'package:ssps_gallery/utils/common_http.dart';
import 'package:http/http.dart' as http;
import 'package:ssps_gallery/utils/toast_message.dart';


class EventDetailsController extends GetxController {
  late EventDetailsResponse eventDetailsResponse;
  bool isLoading = true;
  bool EventFound = false;

  eventDetailsApi({required String eventName}) async {
    try {
      updateIsLoading(true);


      http.Response response = await HttpApi.getApi(
        apiUrl: "getEventdetails/$eventName",
      );

      updateIsLoading(false);
      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        if (responseData["message"] != null && responseData["message"] == "NO EVENT FOUND") {
          EventFound = false;
          eventDetailsResponse = EventDetailsResponse.fromJson(responseData);
        } else {
          EventFound = true;
          eventDetailsResponse = EventDetailsResponse.fromJson(responseData);
        }
        update();
      } else {
        OkToastMessage.showErrorOkToast(
          Strings.somethingWentWrong,
          position: ToastPosition.bottom,
        );
      }
    } catch (e) {
      updateIsLoading(false);
      OkToastMessage.showErrorOkToast(
        Strings.somethingWentWrong,
        position: ToastPosition.bottom,
      );
      // print("ERROR  ::  $e");
    }
  }

  void updateIsLoading(bool isProgress) {
    isLoading = isProgress;
    update();
  }
}
