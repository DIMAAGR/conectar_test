class TokenEntity {
  final String accessToken;
  final String refreshToken;
  final DateTime refreshExpiry;

  TokenEntity({required this.accessToken, required this.refreshToken, required this.refreshExpiry});

  factory TokenEntity.empty() {
    return TokenEntity(
      accessToken: '',
      refreshToken: '',
      refreshExpiry: DateTime.fromMillisecondsSinceEpoch(0),
    );
  }
}
