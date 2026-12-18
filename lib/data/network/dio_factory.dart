// ignore_for_file: prefer_initializing_formals, constant_identifier_names

import 'package:clean_archiricture_app/app/constants.dart';
import 'package:clean_archiricture_app/app/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

const String APPLICATION_JSON = 'application/json';
const String CONTENT_TYPE = 'content-type';
const String ACCEPT = 'accept';
const String AUTHORIZATION = 'authorization';
const String DEFAULT_LANGUAGE = 'language';

class DioFactory {
  final SharedPrefs _sharedPrefs;
  static const Duration _timeout = Duration(milliseconds: Constants.timeout);

  Dio? _dio;

  DioFactory({required this._sharedPrefs});

  /// نرجع نفس الـ instance في كل مرة
  Dio getDio() => _dio ??= _createDio();

  Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: Constants.baseUrl,
        headers: {
          CONTENT_TYPE: APPLICATION_JSON,
          ACCEPT: APPLICATION_JSON,
          AUTHORIZATION: Constants.token,
          DEFAULT_LANGUAGE: _sharedPrefs.getAppLanguage(),
        },
        connectTimeout: _timeout,
        sendTimeout: _timeout,
        receiveTimeout: _timeout,
      ),
    );

    // Logger في الـ debug فقط
    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: true,
          responseHeader: true,
        ),
      );
    }

    return dio;
  }
}
