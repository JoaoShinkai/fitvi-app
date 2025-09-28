import 'package:fitvi_app/model/token_payload_model.dart';

abstract class IUserRepository {
  Future<TokenPayloadModel> login(String email, String password);
}
