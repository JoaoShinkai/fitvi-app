import 'package:fitvi_app/model/training_session_exercise.dart';

class HistoricTrainingSessionExerciseModel {
  final int id;
  final int? idHistoricTrainingSession;
  final int? idTrainingSessionExercise;
  final bool isFinished;
  final String? executedAt;
  final TrainingSessionExercise? trainingSessionExercise;

  HistoricTrainingSessionExerciseModel({
    required this.id,
    this.idHistoricTrainingSession,
    this.idTrainingSessionExercise,
    required this.isFinished,
    this.executedAt,
    this.trainingSessionExercise,
  });

  HistoricTrainingSessionExerciseModel copyWith({bool? isFinished}) {
    return HistoricTrainingSessionExerciseModel(
      id: id,
      idHistoricTrainingSession: idHistoricTrainingSession,
      idTrainingSessionExercise: idTrainingSessionExercise,
      isFinished: isFinished ?? this.isFinished,
      executedAt: executedAt,
      trainingSessionExercise: trainingSessionExercise,
    );
  }

  factory HistoricTrainingSessionExerciseModel.fromMap(
      Map<String, dynamic> map) {
    return HistoricTrainingSessionExerciseModel(
      id: map['id'] as int,
      idHistoricTrainingSession: map['id_historic_training_session'] as int?,
      idTrainingSessionExercise:
          map['id_training_session_exercise'] as int?,
      isFinished: (map['is_finished'] == 1 || map['is_finished'] == true),
      executedAt: map['executed_at'] as String?,
      trainingSessionExercise: map['training_session_exercise'] != null
          ? TrainingSessionExercise.fromMap(
              map['training_session_exercise'] as Map<String, dynamic>)
          : null,
    );
  }
}
