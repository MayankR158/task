import 'package:get/get.dart';

import '../data/services/api_service.dart';

class Binding extends Bindings {
  @override
  void dependencies() async {
    Get.lazyPut<ApiService>(() => ApiService());
  }
}
