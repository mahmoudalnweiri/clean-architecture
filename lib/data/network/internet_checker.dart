import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

abstract class InternetChecker {
  Future<bool> get isConnected;
}

class InternetCheckerImpl implements InternetChecker {
  final InternetConnection _connection;

  InternetCheckerImpl({required this._connection});
  
  @override
  Future<bool> get isConnected => _connection.hasInternetAccess;
}
