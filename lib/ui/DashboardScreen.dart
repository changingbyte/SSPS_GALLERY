// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/controllers/AlbumController.dart';
import 'package:ssps_gallery/controllers/DashboardController.dart';
import 'package:ssps_gallery/controllers/EventDetailsController.dart';
import 'package:ssps_gallery/controllers/FavoriteController.dart';
import 'package:ssps_gallery/controllers/ImageSearchController.dart';
import 'package:ssps_gallery/helper/PreferenceHelper.dart';
import 'package:ssps_gallery/ui/AlbumCategoryScreen.dart';
import 'package:ssps_gallery/ui/FavoriteScreen.dart';
import 'package:ssps_gallery/ui/ImageSearchScreen.dart';
import 'package:ssps_gallery/ui/SelfieScreen.dart';
import 'package:ssps_gallery/ui/on_boarding/MobileNumberScreen.dart';
import 'package:ssps_gallery/ui/portfolio.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:ssps_gallery/utils/AppCommonFunction.dart';
import 'package:ssps_gallery/utils/AppStyle.dart';
import 'package:ssps_gallery/widgets/Txt.dart';

import '../utils/Strings.dart';
import '../utils/open_whatsapp.dart';
import '../utils/toast_message.dart';
import 'EventScreen.dart';
import 'EventDetailsScreen.dart';
import 'ServiceScreen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  DashboardController dashboardController = Get.put(DashboardController());
  ImageSearchController imageSearchController = Get.put(ImageSearchController());
  FavoriteController favoriteController = Get.put(FavoriteController());
  AlbumController albumController = Get.put(AlbumController());
  EventDetailsController eventDetailsController = Get.put(EventDetailsController());

  @override
  void initState() {
    super.initState();
    dashboardController.pageController = PageController(
      initialPage: 0,
      keepPage: true,
    );
    _fetchData();

  }

  void _fetchData() {
    checkInternet().then((value) {
      if (value) {
        imageSearchController.selectedImage.clear();

        // Event Images API
        imageSearchController.getSearchImageApi(
          eventId: PreferenceHelper().getEventId(),
          authToken: PreferenceHelper().getAuthToken(),
          userId: PreferenceHelper().getMobileNumber(),
          showLoading: true,
        );

        // Favorite Screen API
        favoriteController.getFavoriteListApi(
          eventId: PreferenceHelper().getEventId(),
          userId: PreferenceHelper().getMobileNumber().toString(),
        );

        // Album List API
        albumController.getAlbumListApi(
          eventId: PreferenceHelper().getEventId(),
        ).then((value) {
          for (var element in value.data!) {
            albumController.albumTitle.add(element.albumName!);
          }
        });

        // Event Details API
        eventDetailsController.eventDetailsApi(
          eventName: PreferenceHelper().getEventId(),
        );
      } else {
        OkToastMessage.showErrorOkToast(
          Strings.checkInternet,
          position: ToastPosition.bottom,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return GetBuilder(
      builder: (DashboardController controller) {
        return Scaffold(
          appBar: AppBar(
            toolbarHeight: 0,
            elevation: 0,
            systemOverlayStyle: SystemUiOverlayStyle(
              statusBarColor: BG, // status bar color
              statusBarIconBrightness: Brightness.dark, // status bar icon color
            ),
          ),
          body: Container(
            height: size.height,
            width: size.width,
            decoration: bgImage(),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox.shrink(),
                      Padding(
                        padding: const EdgeInsets.only(left: 30, top: 15),
                        child: Column(
                          children: [
                            Txt(
                              "Shyam Sarkar Photo Studio",
                              fontSize: 20,
                              fontFamily: fontPrata,
                              fontWeight: FontWeight.w700,
                              color: primaryColor,
                            ),
                            /*PreferenceHelper().getEventId().isEmpty
                                      ? Container()
                                      : Txt(
                                          "#${PreferenceHelper().getEventId().toString()}",
                                          fontSize: 15,
                                          fontFamily: fontLeague,
                                          decoration: TextDecoration.underline,
                                          fontWeight: FontWeight.w400,
                                        ),*/
                          ],
                        ),
                      ),
                      controller.selectedIndex == 2
                          ? GestureDetector(
                        onTap: () {
                          OkToastMessage.showInfoOkToast(
                            "Create an album by long-pressing on a photo, then select the photos you want to include.",
                            position: ToastPosition.bottom,
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: Icon(Icons.info, color: primaryColor),
                        ),
                      )
                          : GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) => optionDialog(),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(
                            top: 10,
                            right: 15,
                          ),
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.transparent,
                            backgroundImage: AssetImage("assets/logo/photo_phactory_logo.png"),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: controller.pageController,
                    physics: NeverScrollableScrollPhysics(),
                    onPageChanged: (value) {},
                    children: [
                      ImageSearchScreen(),
                      FavoriteScreen(),
                      AlbumCategoryScreen(),
                      SelectServicesPage(),
                      EventDetailsScreen(),

                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: primaryColor,
            unselectedItemColor: Colors.grey,
            selectedItemColor: Colors.white,
            currentIndex: controller.selectedIndex,
            onTap: (value) {
              onBottomBarTap(value, controller);
            },
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(icon: Icon(Icons.camera), label: 'Home', backgroundColor: primaryColor),
              BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorite', backgroundColor: primaryColor),
              BottomNavigationBarItem(icon: Icon(Icons.folder_copy), label: 'Album', backgroundColor: primaryColor),
              BottomNavigationBarItem(icon: Icon(Icons.video_collection), label: 'Services', backgroundColor: primaryColor),
              BottomNavigationBarItem(icon: Icon(Icons.account_circle_rounded), label: 'Profile', backgroundColor: primaryColor),
            ],
          ),
          floatingActionButton: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              controller.selectedIndex == 0
                  ? FloatingActionButton(
                onPressed: () {
                  _fetchData();
                },
                child: Icon(Icons.refresh, color: Colors.white),
                backgroundColor: primaryColor,
              )
                  : SizedBox(height: 20),
              SizedBox(height: 10),
              controller.selectedIndex == 3
                  ? FloatingActionButton(
                onPressed: () {
                  OpenWhatsapp(number: eventDetailsController!.eventDetailsResponse!.data!.created_by!);
                },
                child: Icon(Icons.message, color: Colors.white),
                backgroundColor: primaryColor,
              )
                  : SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  onBottomBarTap(int value, DashboardController controller) {
    controller.pageController.jumpToPage(value);
    controller.updateSelectedIndex(value);
  }

  optionDialog() {
    return SimpleDialog(
      title: Text('Choose Option'),
      children: [

        Divider(),
        SimpleDialogItem(
          icon: Icons.person,
          color: primaryColor,
          text: 'Portfolio',
          onPressed: () {
            Get.back();
            Get.to(() => PortfolioPage(showEnterButton: false));
          },
        ),
        Divider(),
        SimpleDialogItem(
          icon: Icons.list,
          color: primaryColor,
          text: 'Change Event',
          onPressed: () {
            Get.offAll(() => EventScreen());
          },
        ),
        Divider(),
        SimpleDialogItem(
          icon: Icons.qr_code_scanner,
          color: primaryColor,
          text: 'Change Selfie',
          onPressed: () {
            Get.back();
            Get.to(() => SelfieScreen(isShowBackButton: true));
          },
        ),
        Divider(),
        SimpleDialogItem(
          icon: Icons.logout,
          color: primaryColor,
          text: 'Logout',
          onPressed: () {
            Get.back();
            PreferenceHelper().prefClear();
            PreferenceHelper().saveIsIntroVisited(true);
            Get.to(MobileNumberScreen());
          },
        ),
      ],
    );
  }
}

class SimpleDialogItem extends StatelessWidget {
  const SimpleDialogItem(
      {super.key, required this.icon, required this.color, required this.text, required this.onPressed});

  final IconData icon;
  final Color color;
  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SimpleDialogOption(
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          //Icon(icon, size: 36.0, color: color),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 16.0),
            child: Txt(
              text,
              fontSize: 17,
              fontWeight: FontWeight.w400,
              fontFamily: fontLeague,
            ),
          ),
        ],
      ),
    );
  }
}
