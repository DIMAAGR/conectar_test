import 'package:web_app/src/features/shared/data/entities/token_entity.dart';
import 'package:web_app/src/features/shared/data/entities/user_entity.dart';

abstract class AuthService {
  String get accessToken;
  bool get isRefreshTokenValid;

  String get userName;
  String get email;

  void setUser(UserEntity user);
  void clearUser();

  void setToken(TokenEntity token);
}
