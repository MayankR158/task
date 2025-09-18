import 'package:get/get.dart';

int getGridCount() {
  var width = Get.width;
  if (width < 600) {
    return 2; // mobile
  } else if (width < 900) {
    return 3; // small tablet
  } else if (width < 1200) {
    return 4; // large tablet
  } else {
    return 5; // desktop / big screens
  }
}

int getPageLimit() {
  var width = Get.width;

  if (width < 600) {
    return 10; // mobile
  } else if (width < 900) {
    return 12; // small tablet
  } else if (width < 1200) {
    return 18; // large tablet
  } else {
    return 20; // desktop
  }
}
