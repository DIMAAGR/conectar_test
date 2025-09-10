import 'package:dartz/dartz.dart';

import '../../../../core/exceptions/failure.dart';
import '../../../shared/data/entities/user_entity.dart';
import '../../../shared/data/enums/user_role_enum.dart';

abstract class IUserInfoUseCase {
  Future<Either<Failure, UserEntity>> call();
}

class UserInfoUseCase implements IUserInfoUseCase {
  @override
  Future<Either<Failure, UserEntity>> call() async {
    return Right(UserEntity(email: '', id: '', name: '', role: UserRoleEnum.user));
  }
}
