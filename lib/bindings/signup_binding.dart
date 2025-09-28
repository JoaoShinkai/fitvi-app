import 'package:fitvi_app/controller/repository/user_repository.dart';
import 'package:fitvi_app/controller/signup_controller.dart';
import 'package:get/get.dart';

class SignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserRepository>(() => UserRepository());

    Get.lazyPut<SignUpController>(
      () => SignUpController(Get.find<UserRepository>()),
    );
  }
}
