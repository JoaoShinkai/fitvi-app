import 'dart:convert';

import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/exceptions/ApiException.dart';
import 'package:fitvi_app/model/session_model.dart';
import 'package:fitvi_app/model/training_model.dart';
import 'package:fitvi_app/model/training_session_exercise.dart';
import 'package:fitvi_app/repository/i_training_repository.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class TrainingRepository implements ITrainingRepository {
  @override
  Future<TrainingModel> create(List<SessionModel> sessions) async {
    var sessionsTraining = [];

    for (SessionModel session in sessions) {
      var sessionsTrainingExercises = [];

      for (TrainingSessionExercise trainingSessionExercise
          in session.exercises ?? []) {
        sessionsTrainingExercises.add({
          "id_exercise": trainingSessionExercise.id_exercise,
          "series": trainingSessionExercise.series,
          "repetitions": trainingSessionExercise.repetitions,
          "observation": trainingSessionExercise.observation,
        });
      }

      sessionsTraining
          .add({"sessions_training_exercises": sessionsTrainingExercises});
    }

    const storage = FlutterSecureStorage();
    String? token = await storage.read(key: 'token');

    var headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final response = await http.post(
      Uri.parse('${Constants.api_url}/training'),
      headers: headers,
      body: jsonEncode({
        'sessions_training': sessionsTraining,
      }),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final Map<String, dynamic> responseMap = jsonDecode(response.body);

      return TrainingModel.fromMap(responseMap);
    } else {
      throw ApiException(response.body, response.statusCode);
    }
  }

  @override
  Future<List<TrainingModel>> list() async {
    const storage = FlutterSecureStorage();
    String? token = await storage.read(key: 'token');

    var headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final response = await http.get(
      Uri.parse('${Constants.api_url}/training'),
      headers: headers,
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final List<dynamic> responseMap = jsonDecode(response.body);

      return responseMap
          .map<TrainingModel>((item) => TrainingModel.fromMap(item))
          .toList();
    } else {
      throw ApiException(response.body, response.statusCode);
    }
  }

  @override
  Future<TrainingModel> find(int id) async {
    const storage = FlutterSecureStorage();
    String? token = await storage.read(key: 'token');

    var headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final response = await http.get(
      Uri.parse('${Constants.api_url}/training/$id'),
      headers: headers,
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final Map<String, dynamic> responseMap = jsonDecode(response.body);

      return TrainingModel.fromMap(responseMap);
    } else {
      throw ApiException(response.body, response.statusCode);
    }
  }
}
