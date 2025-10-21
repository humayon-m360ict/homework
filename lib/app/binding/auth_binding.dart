import 'package:get/get.dart';
import '../../features/auth/presentation/controller/controller_screen.dart';


class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
