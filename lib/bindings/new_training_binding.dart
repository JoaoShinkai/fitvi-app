import 'package:fitvi_app/controller/new_training_controller.dart';
import 'package:fitvi_app/controller/repository/training_repository.dart';
import 'package:get/get.dart';

class NewTrainingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrainingRepository>(() => TrainingRepository());

    Get.lazyPut<NewTrainingController>(
      () => NewTrainingController(Get.find<TrainingRepository>()),
    );
  }
}
