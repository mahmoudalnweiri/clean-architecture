import 'package:clean_archiricture_app/data/data_source/remote_data_source.dart';
import 'package:clean_archiricture_app/data/mappers/authentication_mapper.dart';
import 'package:clean_archiricture_app/data/network/error_handler.dart';
import 'package:clean_archiricture_app/app/failure.dart';
import 'package:clean_archiricture_app/data/network/internet_checker.dart';
import 'package:clean_archiricture_app/app/params/login_params.dart';
import 'package:clean_archiricture_app/data/network/response_status.dart';
import 'package:clean_archiricture_app/domain/entities/login_entity.dart';
import 'package:clean_archiricture_app/domain/repository/repository.dart';
import 'package:fpdart/fpdart.dart';

class RepositoryImpl implements Repository {
  final RemoteDataSource _remoteDataSource;
  final InternetChecker _internetChecker;

  RepositoryImpl({
    required this._remoteDataSource,
    required this._internetChecker,
  });
  @override
  Future<Either<Failure, Authentication>> login(LoginParams loginParams) async {
    if (await _internetChecker.isConnected) {
      // its connected to internet, its safe to call API
      try {
        final response = await _remoteDataSource.login(loginParams);

        if (response.status == ApiInternalStatus.SUCCESS) {
          // success
          // return data
          // either right
          return Right(response.toDomain());
        } else {
          // failure
          // return business error
          // either left
          return Left(
            Failure(
              code: ApiInternalStatus.FAILURE,
              message: response.message ?? ResponseMessage.UNKNOWN,
            ),
          );
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      // return internet connection error
      // either left
      return Left(ResponseStatus.NO_INTERNET_CONNECTION.getFailure());
    }
  }
}
