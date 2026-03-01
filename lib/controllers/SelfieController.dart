import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/models/SelfieResponse.dart';
import 'package:ssps_gallery/utils/AppCommonFunction.dart';
import 'package:ssps_gallery/utils/toast_message.dart';

import '../helper/PreferenceHelper.dart';
import '../utils/ApiUtils.dart';

class SelfieController extends GetxController {
  late SelfieResponse selfieResponse;
  bool isLoading = false;
  XFile? selectedImage;

  Future<SelfieResponse> submitSelfieApi({required String base64Image, required String eventId}) async {
    progressDataLoading(true);
    var payload = {"image": base64Image, "name": eventId};

    printWrapped("--body---  $payload");
    /*http.Response response = await HttpApi.postApi(
      apiUrl: "foundByImagebybase64/",
      isAuthToken: true,
      jsonPayload: payload,
    );*/

    String url = "${ApiUtils.BASE_URL}foundByImagebybase64/";
    http.Response response = await http
        .post(
      Uri.parse(url),
      headers: {
        "Authorization": "Token ${PreferenceHelper().getAuthToken()}",
        "x-api-key":"SSPSGALLERY"
      },
      body: payload,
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

    if (response.statusCode == 200) {
      selfieResponse = SelfieResponse.fromJson(json.decode(response.body));
      progressDataLoading(false);
      return selfieResponse;
    } else {
      //AppCommonFunction.flutterToast(selfieResponse.data!.message, false);
      progressDataLoading(false);
      throw response.body;
    }
  }

  void progressDataLoading(bool isProgress) {
    isLoading = isProgress;
    update();
  }

  void setSelectedImage(XFile file) {
    selectedImage = file;
    update();
  }
}
