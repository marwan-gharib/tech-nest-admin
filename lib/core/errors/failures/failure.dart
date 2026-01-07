import 'package:tech_nest_admin/core/errors/models/error_model.dart';

abstract class Failure {
  final String? message;

  Failure({this.message});
}

class ServerFailure extends Failure {
  final ErrorModel errModel;
  ServerFailure({required this.errModel});
}

class CacheFailure extends Failure {
  CacheFailure({super.message});
}

class UnknownFailure extends Failure {
  UnknownFailure({super.message});
}
