import 'package:fitvi_app/controller/profile_controller.dart';
import 'package:get/get.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    // Get.lazyPut<TrainingRepository>(() => TrainingRepository());

    Get.lazyPut<ProfileController>(
      // () => TrainingsController(Get.find<TrainingRepository>()),
      () => ProfileController(),
    );
  }
}
