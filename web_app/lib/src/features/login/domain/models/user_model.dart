import '../../../shared/data/enums/user_role_enum.dart';
import '../../../shared/data/entities/user_entity.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final UserRoleEnum role;

  UserModel({required this.id, required this.name, required this.email, required this.role});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: UserRoleEnum.values.firstWhere((e) => e.toString() == 'UserRoleEnum.${json['role']}'),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'email': email, 'role': role.value};
  }

  UserEntity toEntity() {
    return UserEntity(id: id, name: name, email: email, role: role);
  }
}
