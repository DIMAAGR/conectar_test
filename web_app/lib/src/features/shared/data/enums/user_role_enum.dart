enum UserRoleEnum {
  admin('admin'),
  user('user'),
  guest('guest');

  final String value;
  const UserRoleEnum(this.value);

  static UserRoleEnum fromString(String role) {
    return UserRoleEnum.values.firstWhere((e) => e.value == role, orElse: () => UserRoleEnum.guest);
  }
}
