import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/di/injection_container.dart';
import 'package:tech_nest_admin/core/errors/exceptions/cache_exception.dart';
import 'package:tech_nest_admin/core/errors/exceptions/server_exception.dart';
import 'package:tech_nest_admin/core/errors/failures/cache_failure.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/errors/failures/server_failure.dart';
import 'package:tech_nest_admin/core/errors/failures/unknown_failure.dart';
import 'package:tech_nest_admin/core/services/local/cache/cache_service.dart';
import 'package:tech_nest_admin/core/session/data/data_source/session_remote_data_source.dart';
import 'package:tech_nest_admin/core/session/domain/repositories/session_repo.dart';

class SessionRepoImpl extends SessionRepo {
  final SessionRemoteDataSource _dataSource;

  SessionRepoImpl(this._dataSource);

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _dataSource.logout();

      sl<CacheService>().clear();

      return Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
