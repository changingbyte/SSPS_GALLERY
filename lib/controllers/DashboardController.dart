import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  int selectedIndex = 0;
  PageController pageController = PageController();


  updateSelectedIndex(int index){
    selectedIndex = index;
    update();
  }


}