import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ssps_gallery/models/FavoriteListResponse.dart';
import 'package:ssps_gallery/utils/ApiUtils.dart';
import '../utils/alice_ref.dart';

class FavoriteController extends GetxController {
  late FavoriteListResponse favoriteListResponse;
  bool isImageLoaded = false;

  Future<FavoriteListResponse> getFavoriteListApi({required String eventId, required String userId}) async {
    progressDataLoading(false);

    /*http.Response response = await HttpApi.getApi(
        apiUrl: "favourite-list/$event_id/$user_id");*/

    http.Response response = await http.get(Uri.parse("${ApiUtils.BASE_URL}favourite-list/$eventId/$userId"));
    aliceRef.onHttpResponse(response);
    // printWrapped("FavoriteListResponse---  ${response.body}");

    if (response.statusCode == 200) {
      favoriteListResponse = FavoriteListResponse.fromJson(json.decode(response.body));
      // print("FAV LENGTH---  ${favoriteListResponse.data?.length}");
      progressDataLoading(true);
      return favoriteListResponse;
    } else {
      throw response.body;
    }
  }

  void progressDataLoading(bool isProgress) {
    isImageLoaded = isProgress;
    update();
  }
}
