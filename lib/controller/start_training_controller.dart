import 'package:fitvi_app/ErrorsHandler/ErrorsHandler.dart';
import 'package:fitvi_app/model/historic_training_session_exercise_model.dart';
import 'package:fitvi_app/model/historic_training_session_model.dart';
import 'package:fitvi_app/repository/i_historic_training_session_repository.dart';
import 'package:get/get.dart';

class StartTrainingController extends GetxController {
  final IHistoricTrainingSessionRepository _repository;

  StartTrainingController(this._repository);

  Rxn<HistoricTrainingSessionModel> historicSession = Rxn(null);
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    final id = int.tryParse(Get.parameters['historic_session_id'] ?? '');
    if (id != null) {
      _load(id);
    } else {
      isLoading.value = false;
    }
  }

  Future<void> _load(int id) async {
    isLoading.value = true;
    try {
      historicSession.value = await _repository.find(id);
    } catch (err) {
      ErrorHandler.handleError(err, Get.context);
    } finally {
      isLoading.value = false;
    }
  }

  List<HistoricTrainingSessionExerciseModel> get exercises =>
      historicSession.value?.exercises ?? [];

  int get doneCount => exercises.where((e) => e.isFinished).length;

  void toggleExercise(int index) {
    final current = exercises[index];
    final newValue = !current.isFinished;

    // Atualiza localmente para resposta imediata na UI
    final updated = current.copyWith(isFinished: newValue);
    final list = List<HistoricTrainingSessionExerciseModel>.from(exercises);
    list[index] = updated;
    historicSession.value = HistoricTrainingSessionModel(
      id: historicSession.value!.id,
      idTraining: historicSession.value!.idTraining,
      idTrainingSession: historicSession.value!.idTrainingSession,
      isFinished: historicSession.value!.isFinished,
      executedAt: historicSession.value!.executedAt,
      durationSeconds: historicSession.value!.durationSeconds,
      notes: historicSession.value!.notes,
      exercises: list,
    );

    // Persiste na API em background
    _repository.updateExercise(current.id, isFinished: newValue).catchError((_) {
      // Reverte em caso de erro
      final reverted = current.copyWith(isFinished: current.isFinished);
      final revertedList =
          List<HistoricTrainingSessionExerciseModel>.from(exercises);
      revertedList[index] = reverted;
      historicSession.value = HistoricTrainingSessionModel(
        id: historicSession.value!.id,
        idTraining: historicSession.value!.idTraining,
        idTrainingSession: historicSession.value!.idTrainingSession,
        isFinished: historicSession.value!.isFinished,
        executedAt: historicSession.value!.executedAt,
        durationSeconds: historicSession.value!.durationSeconds,
        notes: historicSession.value!.notes,
        exercises: revertedList,
      );
    });
  }
}
