import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/controllers/AlbumController.dart';
import 'package:ssps_gallery/ui/AlbumListScreen.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:ssps_gallery/utils/toast_message.dart';
import 'package:ssps_gallery/widgets/Txt.dart';
import 'package:ssps_gallery/widgets/WidgetButton.dart';

import '../helper/PreferenceHelper.dart';
import '../models/ImageSearchResponse.dart';
import '../utils/AppCommonFunction.dart';
import '../utils/Strings.dart';

class AlbumCategoryScreen extends StatefulWidget {
  const AlbumCategoryScreen({super.key});

  @override
  State<AlbumCategoryScreen> createState() => _AlbumCategoryScreenState();
}

class _AlbumCategoryScreenState extends State<AlbumCategoryScreen> {
  AlbumController albumController = Get.put(AlbumController());

  @override
  void initState() {
    super.initState();
    if (PreferenceHelper().getIsRefreshAlbumPage()) {
      getAlbum();
    }
  }

  getAlbum() async {
    if (await checkInternet()) {
      albumController.getAlbumListApi(eventId: PreferenceHelper().getEventId()).then((value) {
        value.data!.forEach((element) {
          albumController.albumTitle.add(element.albumName!);
        });
      }).whenComplete(() {
        PreferenceHelper().saveIsRefreshAlbumPage(false);
      });
    } else {
      OkToastMessage.showErrorOkToast(
        Strings.checkInternet,
        position: ToastPosition.bottom,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          decoration: bgImage(),
          child: GetBuilder(
            init: AlbumController(),
            builder: (AlbumController controller) {
              return controller.isImageLoaded
                  ? Column(
                children: [
                  SizedBox(height: 10),
                  Expanded(
                      child: controller.albumListResponse != null &&
                          controller.albumListResponse.data!.length > 0
                          ? GridView.builder(
                        itemCount: controller.albumListResponse.data!.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
                        itemBuilder: (context, index) {
                          List<String> albumTitle = controller.albumTitle.toList();

                          return InkWell(
                            onTap: () {
                              List<ImageDatum>? albumPhotos = [];
                              controller.albumListResponse.data!.forEach((element) {
                                if (albumTitle[index] == (element.albumName ?? "")) {
                                  albumPhotos.addAll(element.photos ?? []);
                                }
                              });

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AlbumListScreen(photosList: albumPhotos, title: albumTitle[index]),
                                ),
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.all(10),
                              child: Column(
                                children: [
                                  Stack(
                                    children: [
                                      Transform(
                                        alignment: FractionalOffset.center,
                                        transform: Matrix4.identity()..rotateZ(2 * 3.1415927 / 180),
                                        child: albumImage(controller: controller, index: index),
                                      ),
                                      albumImage(controller: controller, index: index),
                                      Transform(
                                        alignment: FractionalOffset.center,
                                        transform: Matrix4.identity()..rotateZ(-5 * 3.1415927 / 180),
                                        child: albumImage(controller: controller, index: index),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    alignment: Alignment.bottomCenter,
                                    padding: EdgeInsets.only(top: 5),
                                    child: Txt(albumTitle[index],
                                        color: primaryColor, fontWeight: FontWeight.w500, fontSize: 18),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                          : NoDataFound(message: "Oops! No albums created yet!")
                  ),
                ],
              )
                  : AppCommonFunction.commonCircular();
            },
          ),
        ),
      ),
    );
  }

  Widget albumImage({required AlbumController controller, required int index}) {
    return Image.network(
      controller.albumListResponse.data![index].photos![0].thumbnailUrl ?? "",
      fit: BoxFit.cover,
      height: 120,
      width: double.maxFinite,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          "assets/logo/photo_phactory_logo.png",
          height: 80,
          width: Get.width,
        );
      },
    );
  }
}
