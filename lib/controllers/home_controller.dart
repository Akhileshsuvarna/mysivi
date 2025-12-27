import 'package:get/get.dart';

class HomeController extends GetxController {
  var bottomNavIndex = 0.obs;

  var currentTopTab = 0.obs; 

  void changeBottomNavIndex(int index) {
    bottomNavIndex.value = index;
  }

  void changeTopTab(int index) {
    currentTopTab.value = index;
  }
}
