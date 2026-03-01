import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ssps_gallery/models/DownloadFavoriteResponse.dart';
import '../utils/common_http.dart';

class ImagePreviewController extends GetxController {
  DownloadFavoriteResponse? downloadFavoriteResponse;

  Future<DownloadFavoriteResponse?> addFavoriteApi(
      {required String userId,
        required String eventId,
        required String fullname,
        required bool favourite,
        required bool downloaded}) async {
    var payload = jsonEncode({
      "user_id": userId,
      "fullname": fullname,
      "event_id": eventId,
      "properties": {"favourite": favourite, "downloaded": downloaded}
    });

    http.Response response = await HttpApi.postApi(
      apiUrl: "updateuser_images/",
      isAuthToken: false,
      jsonPayload: payload,
    );

    if (response.statusCode == 200) {
      downloadFavoriteResponse = DownloadFavoriteResponse.fromJson(json.decode(response.body));
      update();
      return downloadFavoriteResponse;
    } else {
      throw ("Something went wrong");
    }
  }
}
