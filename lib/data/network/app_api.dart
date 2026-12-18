import 'package:clean_archiricture_app/app/constants.dart';
import 'package:clean_archiricture_app/data/models/models.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'app_api.g.dart';

@RestApi(baseUrl: Constants.baseUrl)
abstract class AppServiceClient {
  factory AppServiceClient(Dio dio, {String baseUrl}) = _AppServiceClient;

  @POST('/customers/login')
  Future<AuthenticationModel> login(
    @Field("email") String email,
    @Field("password") String password,
  );
}
