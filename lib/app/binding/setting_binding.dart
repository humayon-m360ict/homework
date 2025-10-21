import 'package:get/get.dart';
import '../../features/settings/controller/controller_screen.dart';


class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingsController>(() => SettingsController());
  }
}
