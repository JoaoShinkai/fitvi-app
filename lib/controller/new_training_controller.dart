import 'package:fitvi_app/model/exercise_model.dart';
import 'package:fitvi_app/model/session_model.dart';
import 'package:fitvi_app/model/training_session_exercise.dart';
import 'package:fitvi_app/repository/i_training_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewTrainingController extends GetxController {
  final ITrainingRepository _trainingRepository;

  NewTrainingController(this._trainingRepository);

  RxList<SessionModel> sessions =
      RxList([SessionModel(id: 0, name: 'Treino A', exercises: [])]);

  RxBool isCreatingTraining = false.obs;

  void addSession() {
    var treinos = {
      0: 'Treino A',
      1: 'Treino B',
      2: 'Treino C',
      3: 'Treino D',
      4: 'Treino E',
    };

    if (sessions.length > 4) {
      Get.snackbar("Ops", "Limite de sessões atingido");
      return;
    }

    final item = SessionModel(
        id: sessions.length, name: treinos[sessions.length], exercises: []);

    sessions.add(item);
  }

  void addExercise(
    ExerciseModel exercise,
    int series,
    int rep,
    int sessionIndex,
  ) {
    int index = sessions.indexWhere((item) => item.id == sessionIndex);

    if (index != -1) {
      var exercises = sessions[index].exercises;

      final trainingSessionExercise = TrainingSessionExercise(
        id: 0,
        series: series,
        repetitions: rep,
        exercise: exercise,
        id_exercise: exercise.id,
      );

      exercises!.add(trainingSessionExercise);

      sessions[index] = SessionModel(
        id: sessions[index].id,
        name: sessions[index].name,
        exercises: exercises,
      );
    }
  }

  void removeExercise(int sessionId, int exerciseIndex) {
    int index = sessions.indexWhere((item) => item.id == sessionId);

    if (index != -1) {
      final exercises = List<TrainingSessionExercise>.from(
          sessions[index].exercises ?? []);
      exercises.removeAt(exerciseIndex);

      sessions[index] = SessionModel(
        id: sessions[index].id,
        name: sessions[index].name,
        exercises: exercises,
      );
    }
  }

  void createTraining() async {
    try {
      isCreatingTraining.value = true;

      await _trainingRepository.create(sessions);

      Get.back();
    } catch (err) {
      Future.delayed(Duration.zero, () {
        Get.snackbar(
          "Erro ao salvar ficha",
          err.toString(),
          backgroundColor: Colors.red.shade500,
          colorText: Colors.white,
        );
      });
    } finally {
      isCreatingTraining.value = false;
    }
  }
}
