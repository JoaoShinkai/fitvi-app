import 'package:fitvi_app/controller/add_exercise_controller.dart';
import 'package:fitvi_app/controller/repository/category_repository.dart';
import 'package:get/get.dart';

class AddExerciseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CategoryRepository>(() => CategoryRepository());

    Get.lazyPut<AddExerciseController>(
      () => AddExerciseController(Get.find<CategoryRepository>()),
    );
  }
}
