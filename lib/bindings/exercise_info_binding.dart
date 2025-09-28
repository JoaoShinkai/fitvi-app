import 'package:fitvi_app/controller/exercise_info_controller.dart';
import 'package:fitvi_app/controller/repository/exercise_repository.dart';
import 'package:get/get.dart';

class ExerciseInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExerciseRepository>(() => ExerciseRepository());

    Get.lazyPut<ExerciseInfoController>(
      () => ExerciseInfoController(Get.find<ExerciseRepository>()),
    );
  }
}
