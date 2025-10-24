import 'package:get/get.dart';

class NavigationController extends GetxController {
  var currentIndex = 0.obs;
  var punchIn= false.obs;

  void changeTabIndex(int index) {
    currentIndex.value = index;
  }
}
