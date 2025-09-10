import 'package:dartz/dartz.dart';

import '../../../../core/exceptions/failure.dart';
import '../../../shared/data/entities/token_entity.dart';

abstract class ILoginUseCase {
  Future<Either<Failure, TokenEntity>> call({required String email, required String password});
}

class LoginUseCase implements ILoginUseCase {
  @override
  Future<Either<Failure, TokenEntity>> call({
    required String email,
    required String password,
  }) async {
    return Right(
      TokenEntity(
        accessToken: 'example_a',
        refreshToken: 'example_r',
        refreshExpiry: DateTime.now().add(const Duration(minutes: 5)),
      ),
    );
  }
}
