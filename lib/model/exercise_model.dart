import 'dart:convert';

import 'package:fitvi_app/model/category_model.dart';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class ExerciseModel {
  int id;
  String? name;
  String? description;
  String? image;
  String? video;
  List<CategoryModel>? categories;

  ExerciseModel({
    required this.id,
    this.name,
    this.description,
    this.image,
    this.video,
    this.categories,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'image': image,
      'video': video,
      'categories': categories?.map((x) => x.toMap()).toList(),
    };
  }

  factory ExerciseModel.fromMap(Map<String, dynamic> map) {
    return ExerciseModel(
      id: map['id'] as int,
      name: map['name'] != null ? map['name'] as String : null,
      description:
          map['description'] != null ? map['description'] as String : null,
      image: map['image'] != null ? map['image'] as String : null,
      video: map['video'] != null ? map['video'] as String : null,
      categories: map['categories'] != null
          ? List<CategoryModel>.from(
              (map['categories'] as List<dynamic>).map<CategoryModel?>(
                (x) => CategoryModel.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ExerciseModel.fromJson(String source) =>
      ExerciseModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
