import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:ssps_gallery/helper/PreferenceHelper.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import '../portfolio.dart';
import 'MobileNumberScreen.dart';
import '../../models/AppDataResponse.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({Key? key}) : super(key: key);

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  List<String> introScreens = []; // List to store URLs directly
  int currentpage = 0;
  PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    loadIntroScreens();
  }

  void loadIntroScreens() async {
    PreferenceHelper preferenceHelper = PreferenceHelper();
    final appResponseString = await preferenceHelper.getAppResponse();

    if (appResponseString != null) {
      final Map<String, dynamic> appResponseJson = jsonDecode(appResponseString);
      AppData appData = AppData.fromJson(appResponseJson);

      // Populate introScreens with URLs from appData
      setState(() {
        introScreens = appData.introScreens ?? [];
      });
    }
    print('status_____${introScreens}');

    print('status_____${introScreens.length}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomSheet: Container(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: currentpage == 0
                      ? null
                      : () {
                    setState(() {
                      _pageController.animateToPage(currentpage - 1,
                          duration: Duration(seconds: 1), curve: Curves.linear);
                    });
                  },
                  child: Text(
                    'Previous',
                    style: TextStyle(color: currentpage == 0 ? Colors.grey : primaryColor),
                  ),
                ),
                TextButton(
                  style: ButtonStyle(
                      foregroundColor: MaterialStateProperty.all(primaryColor)),
                  onPressed: () {
                    setState(() {
                      if (currentpage == introScreens.length - 1) {
                        PreferenceHelper().saveIsIntroVisited(true);
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PortfolioPage(),
                            ));
                      } else {
                        _pageController.animateToPage(currentpage + 1,
                            duration: Duration(milliseconds: 300), curve: Curves.linear);
                      }
                    });
                  },
                  child: Text(
                      currentpage == introScreens.length - 1 ? 'Finish' : 'Next'),
                ),
              ],
            ),
          ],
        ),
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: introScreens.length,
        onPageChanged: (value) {
          setState(() {
            currentpage = value;
          });
        },
        itemBuilder: (context, index) {
          return OtherScreen.withUrl(introScreens[index]);
        },
      ),
    );
  }
}

class OtherScreen extends StatefulWidget {
  final String imageUrl;

  OtherScreen.withUrl(this.imageUrl);

  @override
  State<OtherScreen> createState() => _OtherScreenState();
}

class _OtherScreenState extends State<OtherScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: Center(
        child: Image.network(
          widget.imageUrl,
          fit: BoxFit.cover,
          height: size.height,
          width: size.width,
          errorBuilder: (_, __, ___) => Container(
            color: Colors.grey.shade200,
            height: size.height,
            width: size.width,
          ),
        ),
      ),
    );
  }
}

