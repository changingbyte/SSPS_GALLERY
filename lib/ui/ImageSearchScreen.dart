// ignore_for_file: prefer_const_constructors

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:oktoast/oktoast.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:ssps_gallery/controllers/ImageSearchController.dart';
import 'package:ssps_gallery/helper/PreferenceHelper.dart';
import 'package:ssps_gallery/ui/ImagePreviewScreen.dart';
import 'package:ssps_gallery/ui/SelfieScreen.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:ssps_gallery/utils/AppStyle.dart';
import 'package:ssps_gallery/utils/ScrollGlowRemove.dart';
import 'package:ssps_gallery/utils/Strings.dart';
import 'package:ssps_gallery/utils/toast_message.dart';
import 'package:ssps_gallery/widgets/Txt.dart';
import 'package:workmanager/workmanager.dart';
import '../utils/AppCommonFunction.dart';
import '../widgets/WidgetButton.dart';

class ImageSearchScreen extends StatefulWidget {
  const ImageSearchScreen({Key? key}) : super(key: key);

  @override
  State<ImageSearchScreen> createState() => _ImageSearchScreenState();
}

class _ImageSearchScreenState extends State<ImageSearchScreen> {
  ImageSearchController imageSearchController = Get.put(ImageSearchController());

  @override
  void initState() {
    super.initState();
    initializeNotifications();
    imageSearchController.selectedFlag.updateAll((key, value) => false);
    imageSearchController.isSelectionMode = false;
    if (PreferenceHelper().getIsRefreshHomePage()) {
      apiCall();
    }
  }
  void initializeNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/launcher_icon');
    final InitializationSettings initializationSettings = InitializationSettings(
        android: initializationSettingsAndroid);
    if (Platform.isAndroid) {
      if (await Permission.notification.isDenied) {
        await Permission.notification.request();
      }
    }
    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
    );
  }
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();
  apiCall() async {
    if (await checkInternet()) {
      imageSearchController
          .getSearchImageApi(
        eventId: PreferenceHelper().getEventId(),
        authToken: PreferenceHelper().getAuthToken(),
        userId: PreferenceHelper().getMobileNumber(),
        showLoading: true,
      )
          .then((value) {
        PreferenceHelper().saveIsRefreshHomePage(false);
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
          height: size.height,
          width: size.width,
          decoration: bgImage(),
          child: GetBuilder<ImageSearchController>(
            builder: (ImageSearchController controller) {
              return controller.isLoading
                  ? AppCommonFunction.commonCircular()
                  : Stack(
                      children: [
                        Column(
                          children: [
                            tagList(controller),
                            controller.imageSearchResponse.data!.isNotEmpty
                                ? Expanded(
                                    child: ScrollConfiguration(
                                      behavior: ScrollGlowRemove(),
                                      child: GridView.builder(
                                        shrinkWrap: true,
                                        itemCount: controller.imageSearchResponse.data!.length,
                                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4),
                                        itemBuilder: (context, index) {
                                          //controller.tagList = controller.imageSearchResponse.data![index].tag ?? "";
                                          controller.selectedFlag[index] = controller.selectedFlag[index] ?? false;
                                          bool? isSelected = controller.selectedFlag[index];
                                          return InkWell(
                                            onTap: () {
                                              if (controller.isSelectionMode) {
                                                onTap(isSelected, index);
                                              } else {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => ImagePreviewScreen(
                                                        imageData: controller.imageSearchResponse.data!,
                                                        mainIndex: index),
                                                  ),
                                                );
                                              }
                                            },
                                            onLongPress: () => onLongPress(isSelected, index),
                                            //onTap: () => onTap(isSelected, index),
                                            child: Container(
                                              margin: EdgeInsets.all(2),
                                              child: Stack(
                                                children: [
                                                  Image.network(
                                                    '${imageSearchController.imageSearchResponse.data![index].thumbnailUrl}',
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
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        _buildSelectIcon(isSelected!),
                                                        Container(
                                                          height: 25,
                                                          padding: const EdgeInsets.only(right: 5.0, bottom: 5.0),
                                                          child: GestureDetector(
                                                            onTap: () {
                                                              // imageSearchController.imageSearchResponse.data[index].properties.favourite == true
                                                              // favourite: (imageSearchController.imageSearchResponse.data![index].properties!.favourite ?? true) == true ? false : true,

                                                              imageSearchController
                                                                  .addFavoriteApi(
                                                                userId: PreferenceHelper().getMobileNumber().toString(),
                                                                fullName: imageSearchController
                                                                        .imageSearchResponse.data![index].fullname ??
                                                                    "",
                                                                eventId: imageSearchController
                                                                        .imageSearchResponse.data![index].eventId ??
                                                                    "",
                                                                favourite: (imageSearchController.imageSearchResponse
                                                                                .data![index].properties!.favourite ??
                                                                            true) ==
                                                                        true
                                                                    ? false
                                                                    : true,
                                                                downloaded: false,
                                                              )
                                                                  .whenComplete(() {
                                                                PreferenceHelper().saveIsRefreshFavPage(true);
                                                              });

                                                              imageSearchController.imageSearchResponse.data![index]
                                                                  .properties!.favourite = !(imageSearchController
                                                                      .imageSearchResponse
                                                                      .data![index]
                                                                      .properties!
                                                                      .favourite ??
                                                                  false);
                                                            },
                                                            child: Icon(
                                                                (imageSearchController.imageSearchResponse.data![index]
                                                                            .properties?.favourite ??
                                                                        false)
                                                                    ? Icons.favorite
                                                                    : Icons.favorite_border,
                                                                color: Colors.red,
                                                                size: 20),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  )
                                : controller.imageSearchResponse.selfie_status! ? Expanded(
                                    child: NoDataFound()
                                  ) : Expanded(
              child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Lottie.asset('assets/animation/no_data_found.json',
                      frameRate: FrameRate.max),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5),
                  child: Text(
                    "Please Upload Selife To Fetch Your Photos",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: fontLeague,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              SizedBox(height: 10), // Add some spacing
              WidgetButton(
                text: 'Upload Your Selfie',
                fontSize: 18,
              onPressed: () {
              // Handle selfie upload logic here
               // Example method for uploading
              Get.off(SelfieScreen(isShowBackButton : true , tag: imageSearchController.selectedTag.toUpperCase() ,));
              },
              ),
              ],
              ),
              )
                          ],
                        ),
                        controller.isTopLoading ? AppCommonFunction.commonCircular() : SizedBox.shrink(),
                      ],
                    );
            },
          ),
        ),
        floatingActionButton: _buildSelectAllButton(imageSearchController),
      ),
    );
  }

  Widget tagList(ImageSearchController controller) {
    if (!controller.imageSearchResponse.tagList!.contains("ONLY ME")) {
      controller.imageSearchResponse.tagList!.insert(0, "ONLY ME");
    }

    return controller.imageSearchResponse.tagList!.isEmpty
        ? SizedBox.shrink()
        : Container(
            height: 50,
            alignment: Alignment.center,
            child: ListView.builder(
              itemCount: controller.imageSearchResponse.tagList!.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    tagFiler(index: index);
                  },
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 500),
                    margin: const EdgeInsets.all(8.0),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                        color: controller.imageSearchResponse.tagList![index] == controller.selectedTag
                            ? primaryColor
                            : null,
                        border: Border.all(width: 0.7),
                        borderRadius: BorderRadius.all(Radius.circular(3))),
                    child: Text(
                      controller.imageSearchResponse.tagList![index].toUpperCase(),
                      style: TextStyle(
                        fontFamily: fontLeague,
                        color: controller.selectedTag == controller.imageSearchResponse.tagList![index] ? white : null,
                        fontWeight: controller.selectedTag == controller.imageSearchResponse.tagList![index]
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                );
              },
            ),
          );
  }

  tagFiler({required int index}) {
    imageSearchController.selectedTag = imageSearchController.imageSearchResponse.tagList![index];

    print("AAA-- ${imageSearchController.selectedTag}");

    if (imageSearchController.selectedTag.toUpperCase() == "ALL") {
      imageSearchController.imageSearchResponse.data = imageSearchController.tempImageSearchResponse.data!;
      setState(() {});
      return;
    } else {
      if (imageSearchController.selectedTag.toUpperCase() == "ONLY ME") {
       if (PreferenceHelper().getIsSelfieUploaded()) {

           imageSearchController.imageSearchResponse.data = imageSearchController.tempImageSearchResponse.data!
               .where((element) => element.properties!.myphoto == true)
               .toList();
           setState(() {});
           return;


       }
       else {
         Get.off(SelfieScreen(isShowBackButton : true , tag: imageSearchController.selectedTag.toUpperCase() ,));
       }
      }
      imageSearchController.imageSearchResponse.data = imageSearchController.tempImageSearchResponse.data!
          .where((element) => element.tag!.contains(imageSearchController.selectedTag))
          .toList();
      setState(() {});
    }
  }
  Widget? _buildSelectAllButton(ImageSearchController controller) {
    bool isFalseAvailable = controller.selectedFlag.containsValue(false);

    if (controller.isSelectionMode) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Select All Button (Up to 50 images)
          FloatingActionButton(
            backgroundColor: Colors.white,
            onPressed: () {
              _selectAll();
            },
            child: Icon(Icons.select_all, color: primaryColor, size: 32),
          ),
          SizedBox(height: 10),

          // Bulk Download Button (Only if images are selected)
          FloatingActionButton(
            backgroundColor: Colors.white,
            onPressed: () {
              List<String> selectedImages = [];
              for (int i = 0; i < controller.imageSearchResponse.data!.length; i++) {
                if (controller.selectedFlag[i] == true) {
                  selectedImages.add(controller.imageSearchResponse.data![i].imageUrl.toString());
                }
              }
              if (selectedImages.isEmpty) {
                Fluttertoast.showToast(msg: "Select images to download.");
                return;
              }
              if (selectedImages.length > 50) {
                Fluttertoast.showToast(msg: "You can download up to 50 photos at a time.");
                return;
              }

              startBulkDownload(selectedImages);
            },
            child: Icon(Icons.download, color: primaryColor, size: 32),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            backgroundColor: Colors.white,
            onPressed: () {
              for (int i = 0; i < imageSearchController.imageSearchResponse.data!.length; i++) {
                if (controller.selectedFlag[i] == true) {
                  controller.selectedImage.add(imageSearchController.imageSearchResponse.data![i].fullname.toString());
                }
              }
              createAlbumDialog(context);
            },
            child: Icon(
              isFalseAvailable ? Icons.folder_copy : Icons.folder_copy,
              color: primaryColor,
              size: 32,
            ),
          ),
          SizedBox(height: 10),
          // Deselect All Button
          FloatingActionButton(
            backgroundColor: Colors.red,
            onPressed: () {
              _removeAllSelection();
            },
            child: Icon(Icons.clear, color: Colors.white, size: 32),
          ),
          SizedBox(height: 90),
        ],
      );
    } else {
      return null;
    }
  }

  void startBulkDownload(List<String> imageUrls) {
    Workmanager().registerOneOffTask(
      "bulkDownloadTask",
      "bulkDownloadTask",
      inputData: {"urls": imageUrls},
    );
    Fluttertoast.showToast(msg: "Download started in the background!");
  }
  void _removeAllSelection() {
    setState(() {
      // Reset all selected flags to false
      imageSearchController.selectedFlag.updateAll((key, value) => false);
      imageSearchController.isSelectionMode = false;
    });
  }

  void _selectAll() {
    int count = 0;

    imageSearchController.selectedFlag.updateAll((key, value) {
      if (count < 50 && imageSearchController.imageSearchResponse.data![key].properties!.restriction == false) {
        count++;
        return true;
      }
      return false;
    });

    setState(() {
      imageSearchController.isSelectionMode = count > 0;
    });

    Fluttertoast.showToast(msg: "Selected $count images (Max: 50)");
  }

  void onTap(bool isSelected, int index) {
    if (imageSearchController.isSelectionMode) {
      setState(() {
        imageSearchController.selectedFlag[index] = !isSelected;
        imageSearchController.isSelectionMode = imageSearchController.selectedFlag.containsValue(true);
      });
    } else {
      // Open Detail Page
    }
  }

  void onLongPress(bool isSelected, int index) {
    if (imageSearchController.imageSearchResponse.data![index].properties!.restriction == false) {
      setState(() {
        imageSearchController.selectedFlag[index] = !isSelected;
        imageSearchController.isSelectionMode = imageSearchController.selectedFlag.containsValue(true);
      });
    } else {
      Fluttertoast.showToast(msg: "This image cannot be selected.");
    }
  }

  Widget _buildSelectIcon(bool isSelected) {
    if (imageSearchController.isSelectionMode) {
      return Icon(
        isSelected ? Icons.check_box : Icons.check_box_outline_blank,
        color: Colors.red,
      );
    } else {
      return SizedBox();
    }
  }

  Future<void> createAlbumDialog(BuildContext context) async {
    String inputText = '';
    final albumKey = GlobalKey<FormState>();

    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Txt(
            'Enter Album Name',
            fontFamily: fontPrata,
            fontWeight: FontWeight.bold,
          ),
          content: Form(
            key: albumKey,
            child: Theme(
              data: ThemeData(
                primaryColor: primaryColor,
                primaryColorDark: primaryColor,
              ),
              child: TextFormField(
                onChanged: (value) {
                  inputText = value; // Update the inputText variable when the text field changes
                },
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return "Please Enter Album Name";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: 'Album Name',
                  fillColor: primaryColor,
                  hintStyle: TextStyle(fontFamily: fontLeague),
                  focusColor: primaryColor,
                  border: textFieldBorder(),
                  enabledBorder: textFieldBorder(),
                  disabledBorder: textFieldBorder(),
                  focusedBorder: textFieldBorder(),
                  errorBorder: textFieldBorder(),
                  focusedErrorBorder: textFieldBorder(),
                ),
              ),
            ),
          ),
          actions: <Widget>[
            Padding(
              padding: const EdgeInsets.only(right: 15),
              child: ElevatedButton(
                onPressed: () {
                  if (albumKey.currentState!.validate()) {
                    Navigator.of(context).pop(inputText);
                    imageSearchController
                        .createAlbumApi(
                      albumName: inputText,
                      eventId: imageSearchController.imageSearchResponse.data![0].eventId ?? "",
                      fullNameList: imageSearchController.selectedImage,
                      userId: PreferenceHelper().getMobileNumber().toString(),
                    )
                        .then((value) {
                      Fluttertoast.showToast(msg: value.data.toString());

                      imageSearchController.selectedFlag.clear();
                      imageSearchController.selectedImage.clear();
                      imageSearchController.isSelectionMode = false;
                      PreferenceHelper().saveIsRefreshAlbumPage(true);
                      setState(() {});
                      //BottomBarScreenState().onBottomBarTap(2);
                    });
                  }
                },
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(primaryColor),
                ),
                child: Txt(
                  'Create',
                  color: white,
                  fontFamily: fontLeague,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  OutlineInputBorder textFieldBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(2.0),
      borderSide: BorderSide(color: primaryColor),
    );
  }
}
