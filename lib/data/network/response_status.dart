// ignore_for_file: constant_identifier_names

import 'package:clean_archiricture_app/app/failure.dart';

enum ResponseStatus {
  SUCCESS,
  NO_CONTENT,
  BAD_REQUEST,
  FORBIDDEN,
  UNAUTORISED,
  NOT_FOUND,
  INTERNAL_SERVER_ERROR,
  CONNECT_TIMEOUT,
  CANCEL,
  RECIEVE_TIMEOUT,
  SEND_TIMEOUT,
  CACHE_ERROR,
  NO_INTERNET_CONNECTION,
  UNKNOWN,
}

extension ResponseStatusExtension on ResponseStatus {
  Failure getFailure() {
    switch (this) {
      case ResponseStatus.SUCCESS:
        return Failure(
          code: ResponseCode.SUCCESS,
          message: ResponseMessage.SUCCESS,
        );
      case ResponseStatus.NO_CONTENT:
        return Failure(
          code: ResponseCode.NO_CONTENT,
          message: ResponseMessage.NO_CONTENT,
        );
      case ResponseStatus.BAD_REQUEST:
        return Failure(
          code: ResponseCode.BAD_REQUEST,
          message: ResponseMessage.BAD_REQUEST,
        );
      case ResponseStatus.FORBIDDEN:
        return Failure(
          code: ResponseCode.FORBIDDEN,
          message: ResponseMessage.FORBIDDEN,
        );
      case ResponseStatus.UNAUTORISED:
        return Failure(
          code: ResponseCode.UNAUThORISED,
          message: ResponseMessage.UNAUThORISED,
        );
      case ResponseStatus.NOT_FOUND:
        return Failure(
          code: ResponseCode.NOT_FOUND,
          message: ResponseMessage.NOT_FOUND,
        );
      case ResponseStatus.INTERNAL_SERVER_ERROR:
        return Failure(
          code: ResponseCode.INTERNAL_SERVER_ERROR,
          message: ResponseMessage.INTERNAL_SERVER_ERROR,
        );
      case ResponseStatus.CONNECT_TIMEOUT:
        return Failure(
          code: ResponseCode.CONNECT_TIMEOUT,
          message: ResponseMessage.CONNECT_TIMEOUT,
        );
      case ResponseStatus.CANCEL:
        return Failure(
          code: ResponseCode.CANCEL,
          message: ResponseMessage.CANCEL,
        );
      case ResponseStatus.RECIEVE_TIMEOUT:
        return Failure(
          code: ResponseCode.RECIEVE_TIMEOUT,
          message: ResponseMessage.RECIEVE_TIMEOUT,
        );
      case ResponseStatus.SEND_TIMEOUT:
        return Failure(
          code: ResponseCode.SEND_TIMEOUT,
          message: ResponseMessage.SEND_TIMEOUT,
        );
      case ResponseStatus.CACHE_ERROR:
        return Failure(
          code: ResponseCode.CACHE_ERROR,
          message: ResponseMessage.CACHE_ERROR,
        );
      case ResponseStatus.NO_INTERNET_CONNECTION:
        return Failure(
          code: ResponseCode.NO_INTERNET_CONNECTION,
          message: ResponseMessage.NO_INTERNET_CONNECTION,
        );
      case ResponseStatus.UNKNOWN:
        return Failure(
          code: ResponseCode.UNKNOWN,
          message: ResponseMessage.UNKNOWN,
        );
    }
  }
}

class ResponseCode {
  static const int SUCCESS = 200; // success with data
  static const int NO_CONTENT = 201; // success without data
  static const int BAD_REQUEST = 400; // failure, API rejected request
  static const int FORBIDDEN = 403; // failure, API rejected request
  static const int UNAUThORISED = 401; // failure, user is not authorised
  static const int NOT_FOUND = 404; // failure, not found in server side
  static const int INTERNAL_SERVER_ERROR = 200; // failure, crash in server side

  // local status code
  static const int CONNECT_TIMEOUT = -1;
  static const int CANCEL = -2;
  static const int RECIEVE_TIMEOUT = -3;
  static const int SEND_TIMEOUT = -4;
  static const int CACHE_ERROR = -5;
  static const int NO_INTERNET_CONNECTION = -6;
  static const int UNKNOWN = -7;
}

/*  
/// If the response contains an error code without message or body
*/
class ResponseMessage {
  static const String SUCCESS = 'Success'; // success with data
  static const String NO_CONTENT = 'Success'; // success without data
  static const String BAD_REQUEST =
      'Bad request, Try again later'; // failure, API rejected request
  static const String FORBIDDEN =
      'Forbidden request, Try again later'; // failure, API rejected request
  static const String UNAUThORISED =
      'User is unathorised, Try again later'; // failure, user is not authorised
  static const String NOT_FOUND =
      'This page is not founded'; // failure, not found in server side
  static const String INTERNAL_SERVER_ERROR =
      'Something went wrong, Try again later'; // failure, crash in server side

  // local status code
  static const String CONNECT_TIMEOUT = 'Timeout error, Try again later';
  static const String CANCEL = 'Request was cancelled, Try again later';
  static const String RECIEVE_TIMEOUT = 'Timeout error, Try again later';
  static const String SEND_TIMEOUT = 'Timeout error, Try again later';
  static const String CACHE_ERROR = 'Cache error, Try again later';
  static const String NO_INTERNET_CONNECTION =
      'No internet, Please check your internet connection';
  static const String UNKNOWN = 'Something went wrong, Try again later';
}

class ApiInternalStatus {
  static const int SUCCESS = 0;
  static const int FAILURE = 1;
}
