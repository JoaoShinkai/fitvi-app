import 'dart:convert';

import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/exceptions/ApiException.dart';
import 'package:fitvi_app/model/category_model.dart';
import 'package:fitvi_app/repository/i_category_repository.dart';
import 'package:http/http.dart' as http;

class CategoryRepository implements ICategoryRepository {
  @override
  Future<List<CategoryModel>> list() async {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json', //
    };

    final response = await http.get(
      Uri.parse('${Constants.api_url}/category'),
      headers: headers,
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final List<dynamic> responseMap = jsonDecode(response.body);

      return responseMap
          .map<CategoryModel>((item) => CategoryModel.fromMap(item))
          .toList();
    } else {
      throw ApiException(response.body, response.statusCode);
    }
  }
}
