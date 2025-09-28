import 'package:fitvi_app/model/exercise_model.dart';

abstract class IExerciseRepository {
  Future<ExerciseModel> find(String id_exercise);
}
