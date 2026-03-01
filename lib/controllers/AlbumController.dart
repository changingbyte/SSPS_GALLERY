import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ssps_gallery/models/AlbumListResponse.dart';
import '../utils/common_http.dart';

class AlbumController extends GetxController {
  late AlbumListResponse albumListResponse;
  Set<String> albumTitle = {};
  bool isImageLoaded = false;

  Future<AlbumListResponse> getAlbumListApi({required String eventId}) async {
    progressDataLoading(false);

    http.Response response = await HttpApi.getApi(apiUrl: "album-list/$eventId/");

    if (response.statusCode == 200) {
      albumListResponse = AlbumListResponse.fromJson(json.decode(response.body));
      progressDataLoading(true);
      return albumListResponse;
    } else {
      throw response.body;
    }
  }

  void progressDataLoading(bool isProgress) {
    isImageLoaded = isProgress;
    update();
  }
}
