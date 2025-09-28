import 'package:fitvi_app/model/user_model.dart';

class TokenPayloadModel {
  final String status;
  final UserModel user;
  final Authorization authorization;

  TokenPayloadModel({
    required this.status,
    required this.user,
    required this.authorization,
  });

  factory TokenPayloadModel.fromJson(Map<String, dynamic> json) {
    return TokenPayloadModel(
      status: json['status'],
      user: UserModel.fromJson(json['user']),
      authorization: Authorization.fromJson(json['authorization']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'user': user.toJson(),
      'authorization': authorization.toJson(),
    };
  }
}

class Authorization {
  final String token;
  final String type;

  Authorization({
    required this.token,
    required this.type,
  });

  factory Authorization.fromJson(Map<String, dynamic> json) {
    return Authorization(
      token: json['token'],
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'type': type,
    };
  }
}
