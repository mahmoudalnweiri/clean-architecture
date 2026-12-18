import 'package:clean_archiricture_app/app/constants.dart';
import 'package:clean_archiricture_app/app/failure.dart';
import 'package:clean_archiricture_app/data/network/response_status.dart';
import 'package:dio/dio.dart';

class ErrorHandler implements Exception {
  late final Failure failure;

  // Named Constructor
  ErrorHandler.handle(dynamic error) {
    if (error is DioException) {
      // dio error so its an error from response of the API pr from dio itself
      failure = _handleError(error);
    } else {
      // unknown error
      failure = ResponseStatus.UNKNOWN.getFailure();
    }
  }
}

Failure _handleError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
      return ResponseStatus.CONNECT_TIMEOUT.getFailure();
    case DioExceptionType.sendTimeout:
      return ResponseStatus.SEND_TIMEOUT.getFailure();
    case DioExceptionType.receiveTimeout:
      return ResponseStatus.RECIEVE_TIMEOUT.getFailure();
    case DioExceptionType.badCertificate:
      return ResponseStatus.UNAUTORISED.getFailure();
    case DioExceptionType.badResponse:
      return Failure(
        code: error.response?.statusCode ?? Constants.zero,
        message: error.response?.statusMessage ?? Constants.empty,
      );
    case DioExceptionType.cancel:
      return ResponseStatus.CANCEL.getFailure();
    case DioExceptionType.connectionError:
      return ResponseStatus.NO_INTERNET_CONNECTION.getFailure();
    case DioExceptionType.unknown:
      return ResponseStatus.UNKNOWN.getFailure();
    case DioExceptionType.transformTimeout:
      return Failure(
        code: error.response?.statusCode ?? Constants.zero,
        message: error.response?.statusMessage ?? Constants.empty,
      );
  }
}
