import 'package:tech_nest_admin/core/errors/models/error_model.dart';

class ServerException implements Exception {
  final ErrorModel errModel;

  ServerException({required this.errModel});
}
