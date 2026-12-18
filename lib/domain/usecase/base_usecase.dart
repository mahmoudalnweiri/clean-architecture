import 'package:clean_archiricture_app/app/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract class BaseUsecase<In, Out> {
  Future<Either<Failure, Out>> execute(In params);
}
