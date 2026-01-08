import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/core/di/injection_container.dart';
import 'package:tech_nest_admin/core/errors/exceptions/server_exception.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/params/auth_params.dart';
import 'package:tech_nest_admin/core/services/local/cache/cache_service.dart';
import 'package:tech_nest_admin/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:tech_nest_admin/features/auth/domain/entities/auth_admin_entity.dart';
import 'package:tech_nest_admin/features/auth/domain/repositories/auth_repo.dart';

class AuthRepoImpl extends AuthRepo {
  final AuthRemoteDataSource _dataSource;

  AuthRepoImpl(this._dataSource);

  @override
  Future<Either<Failure, AuthAdminEntity>> login(AuthParams params) async {
    try {
      final model = await _dataSource.login(params: params);

      sl<CacheService>().setData(key: ApiKeys.token, value: model.data!.token);

      return Right(model.data!.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(errModel: e.errModel));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout(String token) async {
    try {
      await _dataSource.logout(token: token);

      sl<CacheService>().remove(ApiKeys.token);

      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(errModel: e.errModel));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> validateToken() async {
    try {
      final model = await _dataSource.validateToken();

      return Right(model.statusCode == 200);
    } on ServerException catch (e) {
      return Left(ServerFailure(errModel: e.errModel));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
