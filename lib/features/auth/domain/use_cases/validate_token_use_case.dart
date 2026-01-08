import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/features/auth/domain/repositories/auth_repo.dart';

class ValidateTokenUseCase {
  final AuthRepo _repo;

  ValidateTokenUseCase(this._repo);

  Future<Either<Failure, bool>> call() async {
    return await _repo.validateToken();
  }
}
