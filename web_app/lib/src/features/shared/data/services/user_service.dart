import 'package:get/get.dart';
import 'package:web_app/src/features/shared/data/entities/user_entity.dart';

class UserService {
  final Rx<UserEntity?> _currentUser;

  UserService() : _currentUser = Rx<UserEntity?>(null);

  void setUser(UserEntity user) {
    _currentUser.value = user;
  }

  String get userName => _currentUser.value?.name ?? '';
  String get email => _currentUser.value?.email ?? '';
}
