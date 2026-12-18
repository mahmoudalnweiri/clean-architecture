import 'package:freezed_annotation/freezed_annotation.dart';

part 'freezed_data_classes.freezed.dart';

@Freezed()
abstract class LoginObject with _$LoginObject {
  factory LoginObject({@Default('') String username, @Default('') String password}) = _LoginObject;
}
