// import 'package:dio/dio.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import '../../../../core/const/secure_constants.dart';
import '../../domain/auth_service.dart';
import '../entities/token_entity.dart';
import '../entities/user_entity.dart';

class AuthServiceImpl implements AuthService {
  final Rx<UserEntity?> _currentUser;
  final FlutterSecureStorage _storage;

  AuthServiceImpl(this._storage) : _currentUser = Rx<UserEntity?>(null);

  late DateTime _refreshTokenExpire;
  late String _accessToken;

  @override
  void setUser(UserEntity user) => _currentUser.value = user;
  @override
  void clearUser() => _currentUser.value = null;

  /// Save refresh token to secure storage and update in-memory values.
  /// Why Access token is not stored? Because it has a short lifespan and is less sensitive.
  /// Refresh token is stored because it is used to obtain new access tokens.
  /// This approach balances security and usability.
  @override
  void setToken(TokenEntity token) {
    _storage.write(key: SecureConstants.refreshTokenKey, value: token.refreshToken);

    _accessToken = token.accessToken;
    _refreshTokenExpire = token.refreshExpiry;
  }

  @override
  String get accessToken => _accessToken;
  @override
  bool get isRefreshTokenValid => DateTime.now().isBefore(_refreshTokenExpire);

  @override
  String get userName => _currentUser.value?.name ?? '';
  @override
  String get email => _currentUser.value?.email ?? '';
}

// class AuthService {
//   final FlutterSecureStorage _storage;
//   final Dio _refreshDio;
//   final Dio apiDio;
//   final String _refreshPath;

//   Future<String?>? _refreshInFlight;

//   AuthService(this._storage, this._refreshDio, {required String refreshPath, required this.apiDio})
//     : _refreshPath = refreshPath;

//   static const _kAccess = 'accessToken';
//   static const _kRefresh = 'refreshToken';

//   Future<String?> getAccessToken() => _storage.read(key: _kAccess);
//   Future<String?> getRefreshToken() => _storage.read(key: _kRefresh);

//   Future<void> saveTokens({required String access, required String refresh}) async {
//     await _storage.write(key: _kAccess, value: access);
//     await _storage.write(key: _kRefresh, value: refresh);
//   }

//   Future<void> clearTokens() async {
//     await _storage.delete(key: _kAccess);
//     await _storage.delete(key: _kRefresh);
//   }

//   Future<String?> refreshToken() {
//     final inFlight = _refreshInFlight;
//     if (inFlight != null) return inFlight;
//     _refreshInFlight = _doRefresh().whenComplete(() => _refreshInFlight = null);
//     return _refreshInFlight!;
//   }

//   Future<String?> _doRefresh() async {
//     final rt = await getRefreshToken();
//     if (rt == null || rt.isEmpty) return null;

//     try {
//       final resp = await _refreshDio.post(_refreshPath, data: {'refreshToken': rt});

//       final data = resp.data as Map;
//       final newAccess = data['accessToken'] as String?;
//       final newRefresh = (data['refreshToken'] as String?) ?? rt;

//       if (newAccess == null || newAccess.isEmpty) return null;

//       await saveTokens(access: newAccess, refresh: newRefresh);
//       return newAccess;
//     } catch (_) {
//       return null;
//     }
//   }
// }
