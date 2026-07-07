import 'package:fitvi_app/model/historic_training_session_exercise_model.dart';

class HistoricTrainingSessionModel {
  final int id;
  final int? idTraining;
  final int? idTrainingSession;
  final bool isFinished;
  final String? executedAt;
  final int? durationSeconds;
  final String? notes;
  final List<HistoricTrainingSessionExerciseModel>? exercises;

  HistoricTrainingSessionModel({
    required this.id,
    this.idTraining,
    this.idTrainingSession,
    required this.isFinished,
    this.executedAt,
    this.durationSeconds,
    this.notes,
    this.exercises,
  });

  factory HistoricTrainingSessionModel.fromMap(Map<String, dynamic> map) {
    return HistoricTrainingSessionModel(
      id: map['id'] as int,
      idTraining: map['id_training'] as int?,
      idTrainingSession: map['id_training_session'] as int?,
      isFinished: (map['is_finished'] == 1 || map['is_finished'] == true),
      executedAt: map['executed_at'] as String?,
      durationSeconds: map['duration_seconds'] as int?,
      notes: map['notes'] as String?,
      exercises: map['exercises'] != null
          ? (map['exercises'] as List<dynamic>)
              .map((e) => HistoricTrainingSessionExerciseModel.fromMap(
                  e as Map<String, dynamic>))
              .toList()
          : null,
    );
  }
}
