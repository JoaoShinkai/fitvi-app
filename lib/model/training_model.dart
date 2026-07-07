import 'dart:convert';

import 'package:fitvi_app/model/historic_training_session_model.dart';
import 'package:fitvi_app/model/session_model.dart';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class TrainingModel {
  int id;
  String? date;
  List<SessionModel>? training_sessions;
  SessionModel? next_training_session;
  HistoricTrainingSessionModel? currently_historic_training_session;

  TrainingModel({
    required this.id,
    this.date,
    this.training_sessions,
    this.next_training_session,
    this.currently_historic_training_session,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'date': date,
      'training_sessions': training_sessions?.map((x) => x.toMap()).toList(),
      'next_training_session': next_training_session?.toMap(),
    };
  }

  factory TrainingModel.fromMap(Map<String, dynamic> map) {
    return TrainingModel(
      id: map['id'] as int,
      date: map['date'] != null ? map['date'] as String : null,
      training_sessions: map['training_sessions'] != null
          ? List<SessionModel>.from(
              (map['training_sessions'] as List<dynamic>).map<SessionModel?>(
                (x) => SessionModel.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      next_training_session: map['next_training_session'] != null
          ? SessionModel.fromMap(
              map['next_training_session'] as Map<String, dynamic>)
          : null,
      currently_historic_training_session:
          map['currently_historic_training_session'] != null
              ? HistoricTrainingSessionModel.fromMap(
                  map['currently_historic_training_session']
                      as Map<String, dynamic>)
              : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory TrainingModel.fromJson(String source) =>
      TrainingModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
