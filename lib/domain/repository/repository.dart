import 'package:clean_archiricture_app/app/failure.dart';
import 'package:clean_archiricture_app/app/params/login_params.dart';
import 'package:clean_archiricture_app/domain/entities/login_entity.dart';
import 'package:fpdart/fpdart.dart';

// Defines the data operations contract required by the domain layer,
// independent of the actual data source implementation.

// ************************************************************ //
///  Defines what needs to be done, not how it should be done. ///
// ************************************************************ //

abstract class Repository {
  Future<Either<Failure, Authentication>> login(LoginParams loginParams);
}
