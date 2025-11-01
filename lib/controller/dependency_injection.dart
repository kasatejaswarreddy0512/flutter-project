import 'package:api_flutter/controller/gate_controller.dart';
import 'package:get/get.dart';

class DependencyInjection {
  static void init() {
    Get.put(RegisterController());
  }
}
