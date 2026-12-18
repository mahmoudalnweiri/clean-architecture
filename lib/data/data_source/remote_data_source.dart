import 'package:clean_archiricture_app/data/models/models.dart';
import 'package:clean_archiricture_app/data/network/app_api.dart';
import 'package:clean_archiricture_app/app/params/login_params.dart';

abstract class RemoteDataSource {
  Future<AuthenticationModel> login(LoginParams loginParams);
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final AppServiceClient _appServiceClient;

  RemoteDataSourceImpl({required this._appServiceClient});

  @override
  Future<AuthenticationModel> login(LoginParams loginParams) async {
    return await _appServiceClient.login(
      loginParams.email,
      loginParams.password,
    );
  }
}
