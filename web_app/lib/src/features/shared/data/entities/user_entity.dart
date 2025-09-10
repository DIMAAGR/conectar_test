import 'package:web_app/src/features/shared/data/enums/user_role_enum.dart';

class UserEntity {
  final String id;
  final String name;
  final String email;
  final UserRoleEnum role;

  UserEntity({required this.id, required this.name, required this.email, required this.role});

  UserEntity copyWithClearedToken() {
    return UserEntity(id: id, name: name, email: email, role: role);
  }
}
