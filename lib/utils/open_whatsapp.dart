// 📦 Package imports:
import 'dart:convert';

import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/utils/toast_message.dart';
import 'package:url_launcher/url_launcher.dart';

import '../helper/PreferenceHelper.dart';
import '../models/AppDataResponse.dart';
import 'Strings.dart';


class OpenWhatsapp {
  OpenWhatsapp({String? number, String? text}) {
    number ??= Strings.contact;
    text ??= Strings.defMessage;
    _launchWhatsapp( number : number, text: text);
  }


  void _launchWhatsapp({required String number, required String text}) async {

    if (number == null || number == Strings.contact) {
      PreferenceHelper preferenceHelper = PreferenceHelper();
      final appResponseString = await preferenceHelper.getAppResponse();
      AppData appData;
      if (appResponseString != null) {
        final Map<String, dynamic> appResponseJson = jsonDecode(appResponseString);
        appData = AppData.fromJson(appResponseJson);
        number = appData!.pocApp!;
      }
      else
        {
          appData = AppData.fromJson({});
        }
    }

        var whatsappAndroid = Uri.parse(Strings.whatsAppLink + number + Strings.argText + text);

        try{
          await launchUrl(
            whatsappAndroid,
            mode: LaunchMode.externalApplication,
          );
        }
        catch (e){
          OkToastMessage.showErrorOkToast(
            "Can not open whatsapp",
            position: ToastPosition.bottom,
          );
        }
      }

  }

