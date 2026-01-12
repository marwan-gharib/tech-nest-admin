import 'package:dio/dio.dart';
import 'package:tech_nest_admin/core/errors/exceptions/server_exception.dart';

class DioExceptions {
  const DioExceptions._();

  static Never handle(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw const ServerException(
          message:
              'The connection timed out. Please check your internet and try again.',
        );

      case DioExceptionType.connectionError:
        throw const ServerException(
          message:
              'No internet connection. Please check your network settings.',
        );

      case DioExceptionType.cancel:
        throw const ServerException(
          message: 'The request was cancelled. Please try again.',
        );

      case DioExceptionType.badCertificate:
        throw const ServerException(
          message: 'A security issue occurred. Please contact support.',
        );

      case DioExceptionType.badResponse:
        _handleHttpError(e);

      case DioExceptionType.unknown:
        throw const ServerException(
          message: 'An unexpected error occurred. Please try again later.',
        );
    }
  }

  static Never _handleHttpError(DioException e) {
    final statusCode = e.response?.statusCode;

    switch (statusCode) {
      // 3xx Redirection
      case 300:
      case 301:
      case 302:
      case 303:
      case 304:
      case 305:
      case 306:
      case 307:
      case 308:
        throw const ServerException(
          message:
              'The resource you requested has been moved to a new location.',
        );

      // 4xx Client Errors
      case 400:
        throw const ServerException(
          message:
              'The request was invalid. Please check your input and try again.',
        );

      case 401:
        throw const ServerException(
          message: 'Your session has expired. Please login again to continue.',
        );

      case 402:
        throw const ServerException(
          message:
              'Payment is required to proceed. Please complete the payment.',
        );

      case 403:
        throw const ServerException(
          message: 'You do not have permission to perform this action.',
        );

      case 404:
        throw const ServerException(
          message:
              'The requested item could not be found. Please check and try again.',
        );

      case 405:
        throw const ServerException(
          message:
              'This action is not allowed. Please contact support if needed.',
        );

      case 406:
        throw const ServerException(
          message:
              'The request format is not supported. Please modify and try again.',
        );

      case 407:
        throw const ServerException(
          message: 'Authentication is required. Please check your credentials.',
        );

      case 408:
        throw const ServerException(
          message: 'The request timed out. Please try again later.',
        );

      case 409:
        throw const ServerException(
          message:
              'There is a conflict with existing data. Please resolve it and try again.',
        );

      case 410:
        throw const ServerException(
          message: 'This resource is no longer available.',
        );

      case 411:
        throw const ServerException(
          message:
              'Required information is missing. Please provide it and try again.',
        );

      case 412:
        throw const ServerException(
          message:
              'The request conditions were not met. Please check and try again.',
        );

      case 413:
        throw const ServerException(
          message:
              'The uploaded data is too large. Please reduce the size and try again.',
        );

      case 414:
        throw const ServerException(
          message:
              'The request URL is too long. Please shorten it and try again.',
        );

      case 415:
        throw const ServerException(
          message:
              'Unsupported file or content type. Please check and try again.',
        );

      case 416:
        throw const ServerException(
          message:
              'The requested data range is not available. Please adjust and try again.',
        );

      case 417:
        throw const ServerException(
          message: 'The request could not be completed. Please try again.',
        );

      case 418:
        throw const ServerException(
          message: 'An unexpected error occurred. Please try again later.',
        );

      case 421:
        throw const ServerException(
          message:
              'The request was sent to the wrong server. Please try again.',
        );

      case 422:
        throw const ServerException(
          message: 'Some provided data is invalid. Please check and try again.',
        );

      case 423:
        throw const ServerException(
          message: 'This resource is currently locked. Please try again later.',
        );

      case 424:
        throw const ServerException(
          message:
              'The request failed due to another related action. Please resolve it and try again.',
        );

      case 425:
        throw const ServerException(
          message: 'Please wait and try again shortly.',
        );

      case 426:
        throw const ServerException(
          message: 'Please update the app to continue.',
        );

      case 428:
        throw const ServerException(
          message:
              'Additional information is required to continue. Please provide it and try again.',
        );

      case 429:
        throw const ServerException(
          message: 'Too many requests. Please wait and try again later.',
        );

      case 431:
        throw const ServerException(
          message:
              'Request information is too large. Please reduce it and try again.',
        );

      case 451:
        throw const ServerException(
          message:
              'This content is not available in your region. Please contact support.',
        );

      // 5xx Server Errors
      case 500:
        throw const ServerException(
          message: 'Something went wrong on our side. Please try again later.',
        );

      case 501:
        throw const ServerException(
          message:
              'This feature is not supported yet. Please check back later.',
        );

      case 502:
        throw const ServerException(
          message:
              'The server is temporarily unavailable. Please try again later.',
        );

      case 503:
        throw const ServerException(
          message:
              'The service is currently unavailable. Please try again later.',
        );

      case 504:
        throw const ServerException(
          message:
              'The server took too long to respond. Please try again later.',
        );

      case 505:
        throw const ServerException(
          message:
              'The server does not support this request. Please contact support.',
        );

      case 506:
        throw const ServerException(
          message:
              'A server configuration error occurred. Please try again later.',
        );

      case 507:
        throw const ServerException(
          message: 'The server is out of storage. Please try again later.',
        );

      case 508:
        throw const ServerException(
          message:
              'A server processing error occurred. Please try again later.',
        );

      case 510:
        throw const ServerException(
          message:
              'Additional server extensions are required. Please contact support.',
        );

      case 511:
        throw const ServerException(
          message:
              'Network authentication is required. Please check your connection.',
        );

      default:
        throw const ServerException(
          message: 'Something went wrong. Please try again later.',
        );
    }
  }
}
