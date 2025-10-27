import 'dart:async';

import 'package:get/get.dart';

class NavigationController extends GetxController {
  var start= 30.obs;
  var currentIndex = 0.obs;
  var punchIn= false.obs;
  var canResend = false.obs;
  late Timer _timer;

  void changeTabIndex(int index) {
    currentIndex.value = index;
  }

  void startTimer() {
    canResend.value = false;
    start.value = 30;
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
          (Timer timer) {
        if (start.value == 0) {
          timer.cancel();
          canResend.value = true;
        } else {
          start.value--;
        }
      },
    );
  }
}
