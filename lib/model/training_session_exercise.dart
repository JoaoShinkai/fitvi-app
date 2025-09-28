import 'dart:convert';

import 'package:fitvi_app/model/exercise_model.dart';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class TrainingSessionExercise {
  int id;
  int? id_training_session;
  int? id_exercise;
  int? series;
  int? repetitions;
  String? observation;
  ExerciseModel? exercise;
  bool? isFinished;

  TrainingSessionExercise({
    required this.id,
    this.id_training_session,
    this.id_exercise,
    this.series,
    this.repetitions,
    this.observation,
    this.exercise,
    this.isFinished,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'id_training_session': id_training_session,
      'id_exercise': id_exercise,
      'series': series,
      'repetitions': repetitions,
      'observation': observation,
      'exercise': exercise?.toMap(),
      'isFinished': isFinished,
    };
  }

  factory TrainingSessionExercise.fromMap(Map<String, dynamic> map) {
    return TrainingSessionExercise(
      id: map['id'] as int,
      id_training_session: map['id_training_session'] != null
          ? map['id_training_session'] as int
          : null,
      id_exercise:
          map['id_exercise'] != null ? map['id_exercise'] as int : null,
      series: map['series'] != null ? map['series'] as int : null,
      repetitions:
          map['repetitions'] != null ? map['repetitions'] as int : null,
      observation:
          map['observation'] != null ? map['observation'] as String : null,
      exercise: map['exercise'] != null
          ? ExerciseModel.fromMap(map['exercise'] as Map<String, dynamic>)
          : null,
      isFinished: map['isFinished'] != null ? map['isFinished'] as bool : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory TrainingSessionExercise.fromJson(String source) =>
      TrainingSessionExercise.fromMap(
          json.decode(source) as Map<String, dynamic>);
}
