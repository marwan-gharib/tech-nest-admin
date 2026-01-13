import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';

abstract class AppLifecycleRepo {
  Future<Either<Failure, void>> logout();
}
