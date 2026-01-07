import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/features/auth/domain/repositories/auth_repo.dart';

class AuthLogoutUseCase {
  final AuthRepo _repo;

  AuthLogoutUseCase(this._repo);

  Future<Either<Failure, void>> call({required String token}) async {
    return await _repo.logout(token);
  }
}
