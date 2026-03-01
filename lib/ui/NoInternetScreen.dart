// 🐦 Flutter imports:

// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:ssps_gallery/utils/sound_pool.dart';

import '../utils/Strings.dart';
import '../utils/AppStyle.dart';


class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: BG,
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: BG,

            /// for ios (dark icons)
            statusBarBrightness: Brightness.light,

            /// for android (dark icons)
            statusBarIconBrightness: Brightness.dark,
          ),
          child: Container(
            color: BG,
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /*SvgPicture.asset(
                  Assets.utilities.errors.noInternet,
                  height: MediaQuery.of(context).size.height * 0.2,
                ),*/
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: FittedBox(
                    child: Text(
                      Strings.noInternet,
                      style: TextStyle(
                        fontFamily: fontPrata,
                        fontWeight: FontWeight.w400,
                        color: black,
                        fontSize: 32,
                        height: 1.3,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: FittedBox(
                    child: Text(
                      Strings.noInternetMsg,
                      style: TextStyle(
                        fontFamily: fontLeague,
                        fontWeight: FontWeight.w400,
                        color: black,
                        fontSize: 20,
                        height: 1.3,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: SizedBox(
          height: MediaQuery.of(context).size.height * 0.15,
          child: Center(
            child:

            ElevatedButton(
              child: Text("Try Again"),
              onPressed: () {
                /*HapticFeedback.mediumImpact();
                SoundPool().playSound();*/

                print("AAA__----___A__--a-__A_A_A");

              },
            ),

            /*
            TapDebouncer(
              onTapUp: () async {
                *if (await networkInfo.isConnectedNoInternet) {
                  if (screenArguments != null) {
                    if (screenArguments!.route ==
                        OneRoute.authenticationScreen) {
                      localAuthBloc.callUserMoneySignAndProfile(context);
                    } else {
                      screenArguments!.canPop
                          ? Navigator.pop(context)
                          : Navigator.of(context).pushReplacementNamed(
                              screenArguments!.route,
                              arguments: screenArguments,
                            );
                    }
                  }
                }
              },
              onTapDown: () async {
                HapticFeedback.mediumImpact();
                SoundPool().playSound();

                ///Analytics
                gaNoInternetTryAgainButton(); // Google Analytics
                afNoInternetTryAgainButton(); // AppsFlyer
              },
              builder: (
                BuildContext context,
                TapDebouncerFunc? onTapUp,
                TapDebouncerFunc? onTapDown,
              ) {
                return NeoPopButton(
                  color: Colors.transparent,
                  parentColor: Colors.transparent,
                  depth: 5,
                  onTapUp: onTapUp,
                  onTapDown: onTapDown,
                  child: SvgPicture.asset(Assets.utilities.buttons.tryAgain),
                );
              },
            ),
            */


          ),
        ),
      ),
    );
  }
}

