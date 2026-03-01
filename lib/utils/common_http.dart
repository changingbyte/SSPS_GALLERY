import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/helper/PreferenceHelper.dart';
import 'package:ssps_gallery/ui/on_boarding/MobileNumberScreen.dart';
import 'package:ssps_gallery/utils/ApiUtils.dart';
import 'package:ssps_gallery/utils/toast_message.dart';
import 'alice_ref.dart';

class HttpApi {
  static Future<http.Response> postApi(
      {required String apiUrl, bool isAuthToken = true, required dynamic jsonPayload}) async {
    dynamic url = ApiUtils.BASE_URL + apiUrl;
    // print("token---  ${PreferenceHelper().getAuthToken()}");
    // print("URL---  $url");

    http.Response response = await http
        .post(
      Uri.parse(url),
      headers: isAuthToken
          ? {
              "Content-Type": "application/json",
              "Authorization": "Token ${PreferenceHelper().getAuthToken()}",
              "x-api-key":"SSPSGALLERY",

            }
          : {"Content-Type": "application/json",
             "x-api-key":"SSPSGALLERY",},
      body: jsonPayload,
    )
        .timeout(
      const Duration(seconds: 40),
      onTimeout: () {
        return OkToastMessage.showErrorOkToast(
          "Temporary app is under maintenance!",
          position: ToastPosition.bottom,
        );
      },
    );

    aliceRef.onHttpResponse(response);
    // print("STATUS CODE  ::  ${response.statusCode}");
    // print("BODY  ::  ${response.body}");

    dynamic data = jsonDecode(response.body);
    if (data["detail"] != null && data["detail"] == "Invalid token.") {
      PreferenceHelper().clearAllData();
      OkToastMessage.showErrorOkToast(
        "Session Expired",
        position: ToastPosition.bottom,
      );
      Get.offAll(const MobileNumberScreen());
    }

    return response;
  }

  static Future<http.Response> getApi({required String apiUrl,bool isAuthToken = true}) async {
    print("URL---  $apiUrl");
    http.Response response = await http.get(
      Uri.parse(ApiUtils.BASE_URL + apiUrl),
      headers: isAuthToken
          ? {
        "Content-Type": "application/json",
        "Authorization": "Token ${PreferenceHelper().getAuthToken()}",
        "x-api-key":"SSPSGALLERY",

      }
          : {"Content-Type": "application/json",
        "x-api-key":"SSPSGALLERY",},
    ).timeout(
      const Duration(seconds: 30),
      onTimeout: () {
        return OkToastMessage.showErrorOkToast(
          "Temporary app is under maintenance!",
          position: ToastPosition.bottom,
        );
      },
    );

    aliceRef.onHttpResponse(response);
    print('RESPONSE********** ${response.body.isEmpty}');

    print('Status********** ${response.statusCode}');

    if (response.statusCode != 404) {
      dynamic data = jsonDecode(response.body);
      if (data["detail"] != null && data["detail"] == "Invalid token.") {
        PreferenceHelper().clearAllData();
        OkToastMessage.showErrorOkToast(
          "Session Expired",
          position: ToastPosition.bottom,
        );
        Get.offAll(const MobileNumberScreen());
      }
    }

    return response;
  }
}
