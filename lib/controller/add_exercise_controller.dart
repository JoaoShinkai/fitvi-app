import 'package:fitvi_app/ErrorsHandler/ErrorsHandler.dart';
import 'package:fitvi_app/model/category_model.dart';
import 'package:fitvi_app/model/exercise_model.dart';
import 'package:fitvi_app/repository/i_category_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddExerciseController extends GetxController {
  final ICategoryRepository _categoryRepository;

  AddExerciseController(this._categoryRepository);

  RxList<CategoryModel> categories = RxList([]);
  RxInt selectedCategoryIndex = 0.obs;

  final maxSeriesQuantity = 10;
  final maxRepQuantity = 40;

  RxInt selectedSeriesQuantity = 0.obs;
  RxInt selectedRepQuantity = 0.obs;

  TextEditingController observation = TextEditingController();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    loadCategories();
  }

  loadCategories() async {
    try {
      final categories = await _categoryRepository.list();

      this.categories.value = categories;
    } catch (err) {
      ErrorHandler.handleError(err, Get.context);
    }
  }

  confirm(
    ExerciseModel exercise,
    Function(
      ExerciseModel exercise,
      int series,
      int rep,
      int sessionIndex,
    ) addExercise,
    int sessionId,
  ) {
    addExercise(
      exercise,
      selectedSeriesQuantity.value,
      selectedRepQuantity.value,
      sessionId,
    );

    Get.back();
    Get.back();
  }
}
