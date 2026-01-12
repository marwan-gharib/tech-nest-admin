import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/session/domain/repositories/session_repo.dart';

class LogoutUseCase {
  final SessionRepo _repo;

  LogoutUseCase(this._repo);

  Future<Either<Failure, void>> call() async {
    return await _repo.logout();
  }
}
