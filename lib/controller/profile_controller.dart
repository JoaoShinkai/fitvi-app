import 'package:fitvi_app/controller/login_controller.dart';
import 'package:fitvi_app/model/user_model.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final Rx<UserModel?> user = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();
    _loadUser();
  }

  void _loadUser() async {
    user.value = await UserSecureStorage().getUser();
  }

  void logout() async {
    const FlutterSecureStorage().deleteAll();
    Get.offAllNamed('/login');
  }
}
