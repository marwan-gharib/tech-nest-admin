import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/params/auth_params.dart';
import 'package:tech_nest_admin/features/auth/domain/entities/auth_admin_entity.dart';

abstract class AuthRepo {
  Future<Either<Failure, AuthAdminEntity>> login(AuthParams params);
  Future<Either<Failure, void>> logout(String token);
  Future<Either<Failure, bool>> validateToken();
}
