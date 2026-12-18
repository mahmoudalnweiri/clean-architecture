import 'package:clean_archiricture_app/app/failure.dart';
import 'package:clean_archiricture_app/app/params/login_params.dart';
import 'package:clean_archiricture_app/domain/entities/login_entity.dart';
import 'package:clean_archiricture_app/domain/repository/repository.dart';
import 'package:clean_archiricture_app/domain/usecase/base_usecase.dart';
import 'package:fpdart/fpdart.dart';

class LoginUsecase implements BaseUsecase<LoginParams, Authentication> {
  final Repository _repository;

  LoginUsecase({required this._repository});

  @override
  Future<Either<Failure, Authentication>> execute(LoginParams loginParams) async {
    return await _repository.login(loginParams);
  }
}
