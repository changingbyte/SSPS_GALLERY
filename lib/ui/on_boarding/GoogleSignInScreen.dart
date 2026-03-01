// ignore_for_file: prefer_const_constructors

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:ssps_gallery/ui/on_boarding/MobileNumberScreen.dart';
import '../../utils/AppStyle.dart';

class GoogleSignInScreen extends StatefulWidget {
  const GoogleSignInScreen({Key? key}) : super(key: key);

  @override
  State<GoogleSignInScreen> createState() => _GoogleSignInScreenState();
}

class _GoogleSignInScreenState extends State<GoogleSignInScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.0),
                ),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MobileNumberScreen(),
                        ));

                    /*/// Google sign in button
                    signInWithGoogle().then((value) {
                      */ /*print("SIGN IN email ---   ${value.user?.email}");
                      print("SIGN IN displayName ---   ${value.user?.displayName}");
                      print("SIGN IN photoURL ---   ${value.user?.photoURL}");
                      print("SIGN IN UID ---   ${value.user?.uid}");*/ /*
                      PreferenceHelper().saveIsGoogleSignedIn(true);
                      PreferenceHelper().saveUniqueId(value.user?.uid ?? "");
                      PreferenceHelper().saveUserName(value.user?.displayName ?? "");
                      Navigator.push(context, MaterialPageRoute(builder: (context) => HashTagScreen(),));
                    });*/
                  },
                  child: Container(
                    height: 55,
                    padding: EdgeInsets.all(12),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Image.asset("assets/images/google_logo.png", height: 27),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            'Sign In with Google',
                            style: TextStyle(
                                fontSize: 20,
                                height: 1.3,
                                fontWeight: FontWeight.w600,
                                fontFamily: fontPrata,
                                color: Colors.black),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<UserCredential> signInWithGoogle() async {
    // Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    // Obtain the auth details from the request
    final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;

    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );

    // Once signed in, return the UserCredential
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }
}
