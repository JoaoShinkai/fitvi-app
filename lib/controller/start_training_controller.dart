import 'dart:convert';

import 'package:fitvi_app/ErrorsHandler/ErrorsHandler.dart';
import 'package:fitvi_app/model/training_model.dart';
import 'package:fitvi_app/repository/i_training_repository.dart';
import 'package:get/get.dart';

class StartTrainingController extends GetxController {
  final ITrainingRepository _trainingRepository;

  StartTrainingController(this._trainingRepository);

  Rxn<TrainingModel> training = Rxn(null);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    var trainingId = Get.parameters['training_id'] ?? '';

    loadTraining(trainingId);
  }

  void loadTraining(String id) async {
    try {
      final result = await _trainingRepository.find(int.parse(id));

      print(jsonEncode(result));

      training.value = result;
    } catch (err) {
      ErrorHandler.handleError(err, Get.context);
      print(err);
    }
  }

  void finishExercise(int index) {
    var treino = training.value;

    if (treino != null) {
      treino.next_training_session?.exercises?[index].isFinished = true;

      // cria uma nova instância usando o JSON (gambiarra, mas funciona)
      training.value = TrainingModel.fromJson(treino.toJson());
    }
  }
}
