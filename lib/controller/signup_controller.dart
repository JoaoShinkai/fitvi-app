import 'package:fitvi_app/repository/i_user_repository.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  final IUserRepository _userRepository;

  SignUpController(this._userRepository);

  void register() async {
    try {
      // final result = await _userRepository.
    } catch (err) {
      print(err);
    }
  }
}
