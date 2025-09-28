import 'dart:convert';

import 'package:fitvi_app/model/exercise_model.dart';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class CategoryModel {
  int id;
  String? name;
  String? description;
  List<ExerciseModel>? exercises;

  CategoryModel({
    required this.id,
    this.name,
    this.description,
    this.exercises,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'exercises': exercises?.map((x) => x.toMap()).toList(),
    };
  }

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] as int,
      name: map['name'] != null ? map['name'] as String : null,
      description:
          map['description'] != null ? map['description'] as String : null,
      exercises: map['exercises'] != null
          ? List<ExerciseModel>.from(
              (map['exercises'] as List<dynamic>).map<ExerciseModel?>(
                (x) => ExerciseModel.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory CategoryModel.fromJson(String source) =>
      CategoryModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
