// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new

import 'dart:io';
import 'package:media_scanner/media_scanner.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';
import 'package:dio/dio.dart' as diolib;
import 'package:share/share.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import '../controllers/ImagePreviewController.dart';
import '../models/ImageSearchResponse.dart';


class ImagePreviewScreen extends StatefulWidget {
  List<ImageDatum> imageData;
  int mainIndex;
  ImagePreviewScreen({super.key, required this.imageData, required this.mainIndex});

  @override
  State<ImagePreviewScreen> createState() => _ImagePreviewScreenState();
}

class _ImagePreviewScreenState extends State<ImagePreviewScreen> {
  String currentImageUrl = "";

  bool dataLoaded = false;

  final customDirectory = Directory('/storage/emulated/0/DCIM/TGEPhotos');

  ImagePreviewController imagePreviewController = Get.put(ImagePreviewController());

  PageController pageController = PageController();

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  Future<void> onSelectNotification(String? payload) async {
    if (payload != null) {
      // Handle notification selection here
      // Open the file using open_file package
      OpenFile.open(payload);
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
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        if (response.payload != null && response.payload!.isNotEmpty) {
          print("Opening file: ${response.payload}"); // Debugging
          OpenFile.open(response.payload!);
        } else {
          print("No payload received!");
        }
      },
    );
  }

  Future<void> createFolder( Directory dirPath) async {
    try {
      final directory = await getExternalStorageDirectory();
      if (directory != null) {
        if (!dirPath.existsSync()) {
          await dirPath.create(recursive: true);
          //print('Directory created at: ${customDirectory.path}');
        } else {
          //print('Directory already exists at: ${customDirectory.path}');
        }
      } else {
        // print('External storage directory is null.');
      }
    } catch (e) {
      // print('Error creating directory: $e');
    }
  }

  Future<void> downloadImage({required Directory dirPath, required String image}) async {
    final response = await http.get(Uri.parse(image));
    var fileImage = File('${dirPath.path}/${DateTime.now().millisecondsSinceEpoch.toString()}.jpg');
    fileImage.writeAsBytesSync(response.bodyBytes);
    Fluttertoast.showToast(msg: "Image Downloaded");

    // show Notification
    //showNotification('Download Complete', 'Image has been downloaded.');

    /*imagePreviewController.addFavoriteApi(
      user_id: PreferenceHelper().getAuthToken(),
      downloaded: true,
      favourite: (widget.imageData[widget.mainIndex].properties?.favourite ?? false),
      fullname: widget.imageData[widget.mainIndex].fullname ?? "",
      event_id: widget.imageData[widget.mainIndex].eventId ?? "",
    );*/

    return;
  }

  Future<void> _requestPermission(BuildContext context) async {
    final plugin = DeviceInfoPlugin();
    final android = await plugin.androidInfo;
    var status =  android.version.sdkInt <33  ? await Permission.storage.request() : PermissionStatus.granted;
    // print('status_____${status.isDenied}');
    if (status.isGranted) {
      // Permission granted, proceed with app initialization or other tasks
    } else {
      _showPermissionAlert(context);

      // Permission denied, show alert and request again or handle accordingly

    }
  }

  Future<void> _requestNotificationPermission(BuildContext context) async {
    final plugin = DeviceInfoPlugin();
    final android = await plugin.androidInfo;
    var status =  android.version.sdkInt <33  ? await Permission.storage.request() : PermissionStatus.granted;
    // print('status_____${status.isDenied}');
    if (status.isGranted) {
      // Permission granted, proceed with app initialization or other tasks
    } else {
      _showPermissionAlert(context);

      // Permission denied, show alert and request again or handle accordingly

    }
  }

  Future<void> _showPermissionAlert(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Permission Required'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Please grant permission to access storage for image download.'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
                _requestPermission(context); // Request permission again
              },
            ),
          ],
        );
      },
    );
  }


  @override
  void initState() {
    super.initState();
    _requestPermission(context);
    initializeNotifications();
    pageController = PageController(initialPage: widget.mainIndex);
  }

  @override
  Widget build(BuildContext context) {
    currentImageUrl = widget.imageData[widget.mainIndex].imageUrl ?? '';

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        // toolbarHeight: 0,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back,color: white,),
          onPressed: () {
            Get.back();
          },
        ),
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: black,
          statusBarIconBrightness: Brightness.light,
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // AppBar(backgroundColor: black),

          /*Flexible(
            child: PhotoView(
              imageProvider: NetworkImage(imageData[index].imageUrl ?? ''),
              minScale: PhotoViewComputedScale.contained * 1,
              maxScale: PhotoViewComputedScale.contained * 7,
            ),
          ),*/

          Flexible(
            child: PhotoViewGallery.builder(
              itemCount: widget.imageData.length,
              scrollPhysics: const BouncingScrollPhysics(),
              pageController: pageController,
              builder: (BuildContext context, int index) {
                return PhotoViewGalleryPageOptions(
                  imageProvider: NetworkImage(widget.imageData[index].imageUrl ?? ''),
                  initialScale: PhotoViewComputedScale.contained * 1,
                  heroAttributes: PhotoViewHeroAttributes(tag: widget.imageData[index].imageUrl ?? ''),
                );
              },
              onPageChanged: (currentIndex) {
                //print("---CUR INDEX----   $currentIndex");
                currentImageUrl = widget.imageData[currentIndex].imageUrl ?? '';
                widget.mainIndex = currentIndex;
                //print("currentImageUrl----   $currentImageUrl");
              },
            ),
          ),


          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [

                GestureDetector(
                  onTap: () {
                    // print("IS RESTRICTION---    ${widget.imageData[widget.mainIndex].properties!.restriction}");

                    if(widget.imageData[widget.mainIndex].properties!.restriction == true){
                      Fluttertoast.showToast(msg: "Due to security reason Not able to download");
                    }
                    else{
                      _requestPermission(context);
                      _requestNotificationPermission(context);
                      _saveAndShareImage(customDirectory ,currentImageUrl);
                      showNotification("Image Downloaded", customDirectory ,currentImageUrl);
                      Fluttertoast.showToast(msg: "Image Downloaded");

                    }

                    _requestPermission(context);
                  },
                  child: Row(
                    children: [
                      Icon(
                        Icons.download_sharp,
                        color: Colors.white,
                        size: 18,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Text(
                          "Download",
                          style: TextStyle(color: white, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),


                GestureDetector(
                  onTap: () {
                    if(widget.imageData[widget.mainIndex].properties!.restriction == true){
                      Fluttertoast.showToast(msg: "Due to security reason Not able to Share");
                    }
                    else{
                      _requestPermission(context);
                      _ShareImage(customDirectory ,currentImageUrl);
                    }
                  },
                  child: Icon(
                    Icons.share,
                    color: Colors.white,
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }

  String getImageName(String imageUrl) {
    // Extract the last part of the URL after the last '/'
    List<String> parts = imageUrl.split('/');
    String fileName = parts.last;
    String tag = parts[6];
    String event = parts[5];
    String studio = parts[4];
    fileName = studio + '_' + event + "_" +tag + '_' + fileName;
    return fileName;

    // Remove file extension (e.g., .JPG) and replace '/' with '_'

    // String formattedName = imageUrl.replaceAll('/', '_').toLowerCase();
    //
    // // Combine parts to create the final formatted name
    // formattedName = '$formattedName.${fileNameParts[1]}';
    //
    // return formattedName;
  }

  Future<void> _saveAndShareImage(Directory directoryPath ,String imageUrl) async {
    try {
      createFolder(directoryPath);
      Dio dio = diolib.Dio();
      diolib.Response response = await dio.get(
        imageUrl,
        options: Options(responseType: ResponseType.bytes),
      );
      String filename = getImageName(imageUrl);
      // Get the app's documents directory

      final filePath = '${directoryPath.path}/$filename';

      // Save the image file
      File file = File(filePath);
      // print(filePath);
      await file.writeAsBytes(response.data);
      MediaScanner.loadMedia(path: filePath);
    } catch (e) {
      //print('Error saving and sharing image: $e');
    }
  }


  Future<void> _ShareImage(Directory directoryPath ,String imageUrl) async {
    try {
      createFolder(directoryPath);
      Dio dio = diolib.Dio();
      diolib.Response response = await dio.get(
        imageUrl,
        options: Options(responseType: ResponseType.bytes),
      );
      String filename = getImageName(imageUrl);
      // Get the app's documents directory

      final filePath = '${directoryPath.path}/$filename';

      // Save the image file
      File file = File(filePath);
      //print(filePath);
      await file.writeAsBytes(response.data);
      Share.shareFiles([filePath]);
    } catch (e) {
      //print('Error saving and sharing image: $e');
    }
  }

  Future<Uint8List> networkImageToUint8List(String imageUrl) async {
    final response = await http.get(Uri.parse(imageUrl));
    return response.bodyBytes;
  }

  shareImage(String imgUrl) async {
    if (await customDirectory.exists()) {
      final response = await http.get(Uri.parse(imgUrl));
      final dir = getApplicationSupportDirectory();
      var fileImage = File('$dir/${DateTime.now().millisecondsSinceEpoch.toString()}.png');
      fileImage.writeAsBytesSync(response.bodyBytes);
      //Fluttertoast.showToast(msg: "Image Downloaded");
      // print('Directory already exists & Image Download successfully');
      //final result = await Share.shareFiles([fileImage.path], text: "Image Shared");
      return;
    }

    // If the directory does not exist, create it
    try {
      await customDirectory.create(recursive: true);

      // print('Directory created');
    } catch (e) {
      // print('Error creating dire0ctory: $e');
    }
  }


  Future<void> showNotification(String title, Directory directoryPath, String imageUrl) async {
    String filename = getImageName(imageUrl);
    final String filePath = '${directoryPath.path}/$filename';

    AndroidNotificationDetails androidPlatformChannelSpecifics =
    const AndroidNotificationDetails(
      'download_channel', // Channel ID
      'Downloads', // Channel Name
      channelDescription: 'Notification for downloaded files',
      icon: '@mipmap/launcher_icon',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'Download Completed',
    );

    NotificationDetails platformChannelSpecifics =
    NotificationDetails(android: androidPlatformChannelSpecifics);

    await flutterLocalNotificationsPlugin.show(
      0, // Notification ID
      title,
      'Click to open $filename',
      platformChannelSpecifics,
      payload: filePath, // Pass the file path as payload
    );

    print('File downloaded at: $filePath');
  }
}
