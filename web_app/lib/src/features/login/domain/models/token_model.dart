import '../../../shared/data/entities/token_entity.dart';

class TokenModel {
  final String accessToken;
  final String refreshToken;
  final DateTime refreshExpiry;

  TokenModel({required this.accessToken, required this.refreshToken, required this.refreshExpiry});

  factory TokenModel.fromJson(Map<String, dynamic> json) {
    return TokenModel(
      accessToken: json['accessToken'],
      refreshToken: json['refreshToken'],
      refreshExpiry: DateTime.parse(json['refreshExpiry']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'refreshExpiry': refreshExpiry.toIso8601String(),
    };
  }

  TokenEntity toEntity() {
    return TokenEntity(
      accessToken: accessToken,
      refreshToken: refreshToken,
      refreshExpiry: refreshExpiry,
    );
  }
}
