import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/params/auth_params.dart';
import 'package:tech_nest_admin/features/auth/domain/entities/auth_admin_entity.dart';
import 'package:tech_nest_admin/features/auth/domain/repositories/auth_repo.dart';

class AuthLoginUseCase {
  final AuthRepo _repo;

  AuthLoginUseCase(this._repo);

  Future<Either<Failure, AuthAdminEntity>> call({
    required AuthParams params,
  }) async {
    return await _repo.login(params);
  }
}
