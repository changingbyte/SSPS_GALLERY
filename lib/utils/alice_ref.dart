import 'package:flutter/material.dart';
import 'package:flutter_alice/alice.dart';

GlobalKey<NavigatorState> navigateKey = GlobalKey<NavigatorState>();
Alice aliceRef = Alice(navigatorKey: navigateKey,showInspectorOnShake: true, showNotification: true);
