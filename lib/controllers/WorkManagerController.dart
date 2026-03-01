import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:media_scanner/media_scanner.dart';
import 'package:path_provider/path_provider.dart';
import 'package:workmanager/workmanager.dart';

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    List<String> imageUrls = List<String>.from(inputData?['urls'] ?? []);

    final directory = Directory('/storage/emulated/0/DCIM/TGEPhotos');
    final String dirPath = '${directory.path}';
    await directory.create(recursive: true);
    int completed = 0;
    for (String url in imageUrls) {
      try {
        final response = await http.get(Uri.parse(url));
        if (response.statusCode == 200) {
          File file = File('$dirPath/${DateTime.now().millisecondsSinceEpoch.toString()}_${url.split('/').last}');
          await file.writeAsBytes(response.bodyBytes);
          MediaScanner.loadMedia(path: file.path);
          completed++;
        }
      } catch (e) {
        print("Download failed for $url: $e");
      }
      _showProgressNotification(completed, imageUrls.length);
    }

    return Future.value(true);
  });
}


Future<void> _showProgressNotification(int progress, int total) async {
  final FlutterLocalNotificationsPlugin notificationsPlugin = FlutterLocalNotificationsPlugin();
  final AndroidNotificationDetails androidPlatformChannelSpecifics = AndroidNotificationDetails(
    'download_channel', 'Downloads',
    channelDescription: 'Notification for download progress',
    importance: Importance.high,
    priority: Priority.high,
    showProgress: true,
    maxProgress: total,
  );

  final NotificationDetails platformChannelSpecifics = NotificationDetails(android: androidPlatformChannelSpecifics);

  await notificationsPlugin.show(
    0,
    'Downloading Images',
    'Downloaded $progress of $total images',
    platformChannelSpecifics,
    payload: 'bulk_download',
  );

  if (progress == total) {
    await notificationsPlugin.show(
      0,
      'Download Complete',
      'All $total images downloaded successfully.',
      platformChannelSpecifics,
    );
  }
}
