import 'package:fitvi_app/model/historic_training_session_model.dart';

abstract class IHistoricTrainingSessionRepository {
  Future<HistoricTrainingSessionModel> find(int id);
  Future<HistoricTrainingSessionModel> create(
      int idTraining, int idTrainingSession);
  Future<void> updateExercise(int id, {required bool isFinished});
}
