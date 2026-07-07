import 'package:fitvi_app/model/token_payload_model.dart';

abstract class IUserRepository {
  Future<TokenPayloadModel> login(String email, String password);
  Future<TokenPayloadModel> register(String name, String email, String password);
  Future<TokenPayloadModel> me(String token);
}
