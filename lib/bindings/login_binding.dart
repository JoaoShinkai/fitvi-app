import 'package:fitvi_app/controller/login_controller.dart';
import 'package:fitvi_app/controller/repository/user_repository.dart';
import 'package:get/get.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserRepository>(() => UserRepository());

    Get.lazyPut<LoginController>(
      () => LoginController(Get.find<UserRepository>()),
    );
  }
}
