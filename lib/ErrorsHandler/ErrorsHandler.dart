import 'dart:convert';

import 'package:fitvi_app/exceptions/ApiException.dart';
import 'package:fitvi_app/utils/utils.dart';
import 'package:get/get.dart';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class AppError {
  String? message;
  String? statusCode;

  AppError({
    this.message,
    this.statusCode,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': message,
      'statusCode': statusCode,
    };
  }

  factory AppError.fromMap(Map<String, dynamic> map) {
    return AppError(
      message: map['message'] != null ? map['message'] as String : null,
      statusCode:
          map['statusCode'] != null ? map['statusCode'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory AppError.fromJson(String source) =>
      AppError.fromMap(json.decode(source) as Map<String, dynamic>);
}

class ErrorHandler {
  static void handleError(dynamic error, context) {
    if (error is ApiException) {
      try {
        final dynamic responseMap = jsonDecode(error.body);
        final int statusCode = error.statusCode;

        final AppError appError = AppError.fromMap(responseMap);

        if (statusCode == 401) {
          Utils.showSnackbar(context, '${appError.message}', 0);
          Get.toNamed("/");
        } else if (statusCode == 500) {
          Utils.showSnackbar(
              context,
              'Ocorreu um erro interno. Por favor entre em contato com o administrador',
              0);
        } else {
          Utils.showSnackbar(context, '${appError.message}', 0);
        }
      } catch (err) {
        Utils.showSnackbar(context, "Ocorreu um erro - $err", 0);
      }
    } else {
      Utils.showSnackbar(context, "Ocorreu um erro - $error", 0);
    }
  }
}
