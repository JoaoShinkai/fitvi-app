import 'dart:convert';

import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/exceptions/ApiException.dart';
import 'package:fitvi_app/model/historic_training_session_model.dart';
import 'package:fitvi_app/repository/i_historic_training_session_repository.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class HistoricTrainingSessionRepository
    implements IHistoricTrainingSessionRepository {
  Future<Map<String, String>> _headers() async {
    const storage = FlutterSecureStorage();
    final token = await storage.read(key: 'token');
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  @override
  Future<HistoricTrainingSessionModel> find(int id) async {
    final response = await http.get(
      Uri.parse('${Constants.api_url}/historic-training-session/$id'),
      headers: await _headers(),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return HistoricTrainingSessionModel.fromMap(
          jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      throw ApiException(response.body, response.statusCode);
    }
  }

  @override
  Future<void> updateExercise(int id, {required bool isFinished}) async {
    final response = await http.put(
      Uri.parse(
          '${Constants.api_url}/historic-training-session-exercise/$id'),
      headers: await _headers(),
      body: jsonEncode({'is_finished': isFinished}),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(response.body, response.statusCode);
    }
  }

  @override
  Future<HistoricTrainingSessionModel> create(
      int idTraining, int idTrainingSession) async {
    final response = await http.post(
      Uri.parse('${Constants.api_url}/training/start-training'),
      headers: await _headers(),
      body: jsonEncode({'id_training': idTraining}),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return HistoricTrainingSessionModel.fromMap(
          jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      throw ApiException(response.body, response.statusCode);
    }
  }
}
