// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/controllers/FavoriteController.dart';
import 'package:ssps_gallery/controllers/ImageSearchController.dart';
import 'package:ssps_gallery/helper/PreferenceHelper.dart';
import 'package:ssps_gallery/widgets/WidgetButton.dart';

import '../utils/AppCommonFunction.dart';
import '../utils/Strings.dart';
import '../utils/toast_message.dart';
import '../widgets/Txt.dart';
import 'ImagePreviewScreen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({Key? key}) : super(key: key);

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  FavoriteController favoriteController = Get.put(FavoriteController());
  ImageSearchController imageSearchController = Get.put(ImageSearchController());

  @override
  void initState() {
    super.initState();

    if (PreferenceHelper().getIsRefreshFavPage()) {
      getFavoriteList();
    }
  }

  getFavoriteList() async {
    if (await checkInternet()) {
      favoriteController
          .getFavoriteListApi(
        eventId: PreferenceHelper().getEventId(),
        userId: PreferenceHelper().getMobileNumber().toString(),
      )
          .whenComplete(() {
        PreferenceHelper().saveIsRefreshFavPage(false);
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
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: Container(
          decoration: bgImage(),
          child: GetBuilder(
            init: FavoriteController(),
            builder: (FavoriteController controller) {
              return controller.isImageLoaded
                  ? Column(
                      children: [
                        SizedBox(height: 10),
                        Expanded(
                          child: controller.favoriteListResponse.data!.isNotEmpty
                              ? GridView.builder(
                                  itemCount: controller.favoriteListResponse.data!.length,
                                  //itemCount: 6,
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4),
                                  itemBuilder: (context, index) {
                                    return InkWell(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ImagePreviewScreen(
                                              imageData: controller.favoriteListResponse.data!,
                                              mainIndex: index,
                                            ),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        margin: EdgeInsets.all(3),
                                        child: Stack(
                                          children: [
                                            Image.network(
                                              '${controller.favoriteListResponse.data![index].thumbnailUrl}',
                                              fit: BoxFit.cover,
                                              height: size.height / 4,
                                              width: double.maxFinite,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Image.asset(
                                                  "assets/logo/photo_phactory_logo.png",
                                                  //fit: BoxFit.cover,
                                                  height: 80,
                                                  width: Get.width,
                                                );
                                              },
                                            ),
                                            Align(
                                              alignment: Alignment.bottomRight,
                                              child: Container(
                                                height: 25,
                                                padding: const EdgeInsets.all(2),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    imageSearchController
                                                        .addFavoriteApi(
                                                      userId: PreferenceHelper().getMobileNumber(),
                                                      fullName: favoriteController
                                                              .favoriteListResponse.data![index].fullname ??
                                                          "",
                                                      eventId: favoriteController
                                                              .favoriteListResponse.data![index].eventId ??
                                                          "",
                                                      favourite: false,
                                                      downloaded: false,
                                                    )
                                                        .then((value) {
                                                      favoriteController.getFavoriteListApi(
                                                        eventId: PreferenceHelper().getEventId(),
                                                        userId: PreferenceHelper().getMobileNumber().toString(),
                                                      );
                                                      PreferenceHelper().saveIsRefreshHomePage(true);
                                                    });
                                                  },
                                                  child: Icon(
                                                      (controller.favoriteListResponse.data![index].properties
                                                                  ?.favourite ??
                                                              false)
                                                          ? Icons.favorite
                                                          : Icons.favorite_border,
                                                      color: Colors.red,
                                                      size: 20),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                )
                              : Center(
                                  child: NoDataFound(message: "No favorites yet? "),
                                ),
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
}
