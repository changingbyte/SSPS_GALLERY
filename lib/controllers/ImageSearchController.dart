import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ssps_gallery/models/CommonResponse.dart';
import 'package:ssps_gallery/utils/ApiUtils.dart';

import '../models/DownloadFavoriteResponse.dart';
import '../models/ImageSearchResponse.dart';
import '../utils/alice_ref.dart';
import '../utils/common_http.dart';

class ImageSearchController extends GetxController {
  late ImageSearchResponse imageSearchResponse;
  late ImageSearchResponse tempImageSearchResponse;
  late DownloadFavoriteResponse downloadFavoriteResponse;
  late CommonResponse commonResponse;
  bool isLoading = true;
  bool isTopLoading = false;

  bool isSelectionMode = false;

  Map<int, bool> selectedFlag = {};
  List<String> selectedImage = [];

  String selectedTag = "all";

  Future<ImageSearchResponse> getSearchImageApi(
      {required String eventId, required String userId, required String authToken, required bool showLoading}) async {
    if (showLoading) {
      progressDataLoading(true);
    }

    var payload = jsonEncode({"folder_name": eventId, "user_id": userId});

    http.Response response = await HttpApi.postApi(
      apiUrl: "downloadFroms3/",
      isAuthToken: true,
      jsonPayload: payload,
    );


    if (response.statusCode == 200) {
      imageSearchResponse = ImageSearchResponse.fromJson(json.decode(response.body));
      tempImageSearchResponse = ImageSearchResponse.fromJson(json.decode(response.body));
      isTopLoading = false;
      progressDataLoading(false);
      update();
      return imageSearchResponse;
    } else {
      throw ("Something went wrong");
    }
  }

  Future<DownloadFavoriteResponse> addFavoriteApi(
      {required String userId,
      required String eventId,
      required String fullName,
      required bool favourite,
      required bool downloaded}) async {
    //isTopLoading = true;
    update();
    var payload = jsonEncode({
      "user_id": userId,
      "fullname": fullName,
      "event_id": eventId,
      "properties": {"favourite": favourite, "downloaded": downloaded}
    });

    http.Response response = await http.post(
      Uri.parse("${ApiUtils.BASE_URL}updateuser_images/"),
      headers: {
        'Content-Type': 'application/json',
        "x-api-key":"SSPSGALLERY"
      },
      body: payload,
    );

    aliceRef.onHttpResponse(response);
    // print("addFavoriteApi---  ${response.body}");

    if (response.statusCode == 200) {
      downloadFavoriteResponse = DownloadFavoriteResponse.fromJson(json.decode(response.body));

      return downloadFavoriteResponse;
    } else {
      throw ("Something went wrong");
    }
  }

  Future<CommonResponse> createAlbumApi({
    required String albumName,
    required String eventId,
    required List<String> fullNameList,
    required String userId,
  }) async {
    isLoading = true;
    var payload =
        jsonEncode({"albumName": albumName, "fullname": fullNameList, "event_id": eventId, "user_id": userId});

    http.Response response = await HttpApi.postApi(
      apiUrl: "album/",
      isAuthToken: true,
      jsonPayload: payload,
    );

    if (response.statusCode == 200) {
      commonResponse = CommonResponse.fromJson(json.decode(response.body));
      isLoading = false;
      update();
      return commonResponse;
    } else {
      throw ("Something went wrong");
    }
  }

  void progressDataLoading(bool isProgress) {
    isLoading = isProgress;
    update();
  }

  void updateSelectedTag(String tag) {
    selectedTag = tag;
    update();
  }
}
