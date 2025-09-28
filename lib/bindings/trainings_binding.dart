import 'package:fitvi_app/controller/repository/training_repository.dart';
import 'package:fitvi_app/controller/trainings_controller.dart';
import 'package:get/get.dart';

class TrainingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrainingRepository>(() => TrainingRepository());

    Get.lazyPut<TrainingsController>(
      () => TrainingsController(Get.find<TrainingRepository>()),
    );
  }
}
