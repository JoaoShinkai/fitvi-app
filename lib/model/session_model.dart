// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:fitvi_app/model/training_session_exercise.dart';

class SessionModel {
  int id;
  String? name;
  List<TrainingSessionExercise>? exercises;

  SessionModel({
    required this.id,
    this.name,
    this.exercises,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'exercises': exercises?.map((x) => x.toMap()).toList(),
    };
  }

  factory SessionModel.fromMap(Map<String, dynamic> map) {
    return SessionModel(
      id: map['id'] as int,
      name: map['name'] != null ? map['name'] as String : null,
      exercises: map['exercises'] != null
          ? List<TrainingSessionExercise>.from(
              (map['exercises'] as List<dynamic>).map<TrainingSessionExercise?>(
                (x) =>
                    TrainingSessionExercise.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory SessionModel.fromJson(String source) =>
      SessionModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
