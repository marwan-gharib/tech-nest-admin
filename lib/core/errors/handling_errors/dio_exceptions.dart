import 'dart:convert';
import 'dart:developer';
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
    final responseData = e.response?.data;
    String? errorMessage;

    if (responseData != null) {
      if (responseData is Map<String, dynamic>) {
        errorMessage = responseData['message'] ?? responseData['error'];
      } else if (responseData is String) {
        try {
          final decoded = json.decode(responseData);
          if (decoded is Map<String, dynamic>) {
            errorMessage = decoded['message'] ?? decoded['error'];
          }
        } catch (_) {}
      }
    }

    log("$statusCode");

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
              'The requested resource has been moved. Please check the new location.',
        );

      // 4xx Client Errors
      case 400:
        throw const ServerException(
          message: 'Invalid request. Please verify your input and try again.',
        );

      case 401:
        throw ServerException(
          message:
              errorMessage ??
              'Unauthorized access. Please login again or check your credentials.',
        );

      case 402:
        throw const ServerException(
          message: 'Payment required. Please complete the payment to proceed.',
        );

      case 403:
        throw ServerException(
          message:
              errorMessage ??
              'Access denied. You do not have the required permissions.',
        );

      case 404:
        throw ServerException(
          message: errorMessage ?? 'The requested resource could not be found.',
        );

      case 405:
        throw const ServerException(
          message:
              'This action is not allowed. Please contact support if you believe this is an error.',
        );

      case 406:
        throw const ServerException(
          message:
              'The requested format is not supported. Please modify your request and try again.',
        );

      case 407:
        throw const ServerException(
          message:
              'Proxy authentication required. Please check your proxy settings.',
        );

      case 408:
        throw const ServerException(
          message: 'The request timed out. Please try again later.',
        );

      case 409:
        throw const ServerException(
          message:
              'Conflict detected. Please resolve any conflicts and try again.',
        );

      case 410:
        throw const ServerException(
          message: 'The requested resource is no longer available.',
        );

      case 411:
        throw const ServerException(
          message:
              'Missing required information. Please provide the necessary details and try again.',
        );

      case 412:
        throw const ServerException(
          message:
              'Precondition failed. Please verify the request conditions and try again.',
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
          message: 'Unexpected error. Please try again later.',
        );

      case 421:
        throw const ServerException(
          message: 'The request was misdirected. Please try again.',
        );

      case 422:
        throw const ServerException(
          message: 'Invalid data provided. Please check and try again.',
        );

      case 423:
        throw const ServerException(
          message: 'This resource is locked. Please try again later.',
        );

      case 424:
        throw const ServerException(
          message:
              'The request failed due to a dependency. Please resolve the issue and try again.',
        );

      case 425:
        throw const ServerException(
          message: 'Too early. Please wait and try again shortly.',
        );

      case 426:
        throw const ServerException(
          message: 'Upgrade required. Please update the app to continue.',
        );

      case 428:
        throw const ServerException(
          message:
              'Precondition required. Please provide the necessary information and try again.',
        );

      case 429:
        throw const ServerException(
          message: 'Too many requests. Please wait and try again later.',
        );

      case 431:
        throw const ServerException(
          message:
              'Request header fields too large. Please reduce the size and try again.',
        );

      case 451:
        throw const ServerException(
          message:
              'This content is restricted in your region. Please contact support.',
        );

      // 5xx Server Errors
      case 500:
        throw ServerException(
          message:
              errorMessage ?? 'Internal server error. Please try again later.',
        );

      case 501:
        throw const ServerException(
          message:
              'This feature is not supported yet. Please check back later.',
        );

      case 502:
        throw const ServerException(
          message:
              'Bad gateway. The server is temporarily unavailable. Please try again later.',
        );

      case 503:
        throw ServerException(
          message:
              errorMessage ?? 'Service unavailable. Please try again later.',
        );

      case 504:
        throw const ServerException(
          message:
              'Gateway timeout. The server took too long to respond. Please try again later.',
        );

      case 505:
        throw const ServerException(
          message: 'HTTP version not supported. Please contact support.',
        );

      case 506:
        throw const ServerException(
          message:
              'Variant also negotiates. A server configuration error occurred. Please try again later.',
        );

      case 507:
        throw const ServerException(
          message: 'Insufficient storage. Please try again later.',
        );

      case 508:
        throw const ServerException(
          message:
              'Loop detected. A server processing error occurred. Please try again later.',
        );

      case 510:
        throw const ServerException(
          message:
              'Not extended. Additional server extensions are required. Please contact support.',
        );

      case 511:
        throw const ServerException(
          message:
              'Network authentication required. Please check your connection.',
        );

      default:
        throw ServerException(
          message:
              errorMessage ?? 'An unexpected error occurred. Please try again.',
        );
    }
  }
}
