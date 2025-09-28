import 'package:fitvi_app/controller/repository/training_repository.dart';
import 'package:fitvi_app/controller/start_training_controller.dart';
import 'package:get/get.dart';

class StartTrainingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrainingRepository>(() => TrainingRepository());

    Get.lazyPut<StartTrainingController>(
      () => StartTrainingController(Get.find<TrainingRepository>()),
    );
  }
}
