import 'package:fitvi_app/model/session_model.dart';
import 'package:fitvi_app/model/training_model.dart';

abstract class ITrainingRepository {
  Future<TrainingModel> create(List<SessionModel> sessions);
  Future<List<TrainingModel>> list();
  Future<TrainingModel> find(int id);
}
