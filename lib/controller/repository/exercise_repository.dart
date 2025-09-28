import 'dart:convert';

import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/exceptions/ApiException.dart';
import 'package:fitvi_app/model/exercise_model.dart';
import 'package:fitvi_app/repository/i_exercise_repository.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class ExerciseRepository implements IExerciseRepository {
  @override
  Future<ExerciseModel> find(String id_exercise) async {
    const storage = FlutterSecureStorage();
    String? token = await storage.read(key: 'token');

    var headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final response = await http.get(
      Uri.parse('${Constants.api_url}/exercise/$id_exercise'),
      headers: headers,
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final Map<String, dynamic> responseMap = jsonDecode(response.body);

      return ExerciseModel.fromMap(responseMap);
    } else {
      throw ApiException(response.body, response.statusCode);
    }
  }
}
