import 'package:fitvi_app/ErrorsHandler/ErrorsHandler.dart';
import 'package:fitvi_app/controller/login_controller.dart';
import 'package:fitvi_app/model/training_model.dart';
import 'package:fitvi_app/model/user_model.dart';
import 'package:fitvi_app/repository/i_historic_training_session_repository.dart';
import 'package:fitvi_app/repository/i_training_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrainingsController extends GetxController {
  final ITrainingRepository _trainingRepository;
  final IHistoricTrainingSessionRepository _historicRepository;

  TrainingsController(this._trainingRepository, this._historicRepository);

  Rx<UserModel?> user = Rx<UserModel?>(null);
  RxList<TrainingModel> trainings = RxList([]);
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
    loadTrainings();
  }

  void loadData() async {
    user.value = await UserSecureStorage().getUser();
  }

  Future<void> loadTrainings() async {
    isLoading.value = true;
    try {
      trainings.value = await _trainingRepository.list();
    } catch (err) {
      ErrorHandler.handleError(err, Get.context);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> startSession(TrainingModel training) async {
    final existing = training.currently_historic_training_session;

    if (existing != null) {
      Get.toNamed(
        '/start-training',
        parameters: {'historic_session_id': '${existing.id}'},
      );
      return;
    }

    final nextSession = training.next_training_session;
    if (nextSession == null) {
      Get.snackbar(
        'Sem sessão disponível',
        'Este treino não possui sessão configurada.',
        backgroundColor: Colors.red.shade500,
        colorText: Colors.white,
      );
      return;
    }

    try {
      final historic = await _historicRepository.create(
        training.id,
        nextSession.id,
      );
      Get.toNamed(
        '/start-training',
        parameters: {'historic_session_id': '${historic.id}'},
      );
    } catch (err) {
      ErrorHandler.handleError(err, Get.context);
    }
  }
}
