import 'dart:convert';

import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/exceptions/ApiException.dart';
import 'package:fitvi_app/model/token_payload_model.dart';
import 'package:fitvi_app/repository/i_user_repository.dart';
import 'package:http/http.dart' as http;

class UserRepository implements IUserRepository {
  @override
  Future<TokenPayloadModel> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('${Constants.api_url}/user/login'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json', //
      },
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final Map<String, dynamic> responseMap = jsonDecode(response.body);

      return TokenPayloadModel.fromJson(responseMap);
    } else {
      throw ApiException(response.body, response.statusCode);
    }
  }

  @override
  Future<TokenPayloadModel> me(String token) async {
    final response = await http.get(
      Uri.parse('${Constants.api_url}/user/me'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final Map<String, dynamic> responseMap = jsonDecode(response.body);
      return TokenPayloadModel.fromJson(responseMap);
    } else {
      throw ApiException(response.body, response.statusCode);
    }
  }

  @override
  Future<TokenPayloadModel> register(
      String name, String email, String password) async {
    final response = await http.post(
      Uri.parse('${Constants.api_url}/user'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json', //
      },
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final Map<String, dynamic> responseMap = jsonDecode(response.body);

      return TokenPayloadModel.fromJson(responseMap);
    } else {
      throw ApiException(response.body, response.statusCode);
    }
  }
}
