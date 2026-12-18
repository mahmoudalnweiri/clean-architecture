import 'dart:async';

import 'package:clean_archiricture_app/app/params/login_params.dart';
import 'package:clean_archiricture_app/domain/usecase/login_usecase.dart';
import 'package:clean_archiricture_app/presentation/base/base_view_model.dart';
import 'package:clean_archiricture_app/presentation/common/freezed_data_classes.dart';

class LoginViewModel
    implements BaseViewModel, LoginViewModelInputs, LoginViewModelOutputs {
  final StreamController<String> _userNameStreamController =
      StreamController<String>.broadcast();
  final StreamController<String> _passwordStreamController =
      StreamController<String>.broadcast();
  final StreamController<void> _areAllInputsValidStreamController =
      StreamController<void>.broadcast();
  final LoginUsecase _loginUsecase;
  var loginObject = LoginObject();

  LoginViewModel(this._loginUsecase);

  @override
  void dispose() {
    _userNameStreamController.close();
    _passwordStreamController.close();
  }

  @override
  void start() {}

  @override
  Sink<dynamic> get inputUserName => _userNameStreamController.sink;

  @override
  Sink<dynamic> get inputpassword => _passwordStreamController.sink;

  @override
  Sink<dynamic> get inputAreAllInputsValid =>
      _areAllInputsValidStreamController.sink;

  @override
  Stream<bool> get outputIsPasswordValid => _passwordStreamController.stream
      .map((password) => _isPasswordValid(password));

  @override
  Stream<bool> get outputIsUserNameValid => _userNameStreamController.stream
      .map((username) => _isUserNameValid(username));

  @override
  Stream<bool> get outputAreAllInputsValid => _areAllInputsValidStreamController
      .stream
      .map((_) => _areAllInputsValid());

  bool _isPasswordValid(String password) {
    return password.isNotEmpty;
  }

  bool _isUserNameValid(String username) {
    return username.isNotEmpty;
  }

  @override
  setPassword(String password) {
    loginObject = loginObject.copyWith(password: password);
    inputpassword.add(password);
    inputAreAllInputsValid.add(null);
  }

  @override
  setUserName(String username) {
    loginObject = loginObject.copyWith(username: username);
    inputUserName.add(username);
  }

  @override
  Future<void> sumbit() async {
    final result = await _loginUsecase.execute(
      LoginParams(email: loginObject.username, password: loginObject.password),
    );
    result.fold(
      (failure) {
        print(failure.code);
        print(failure.message);
      },
      (data) {
        print(data.customer?.name);
      },
    );
  }

  bool _areAllInputsValid() {
    return _isUserNameValid(loginObject.username) &&
        _isPasswordValid(loginObject.password);
  }
}

abstract class LoginViewModelInputs {
  void setUserName(String username);
  void setPassword(String password);
  void sumbit();

  Sink get inputUserName;
  Sink get inputpassword;
  Sink get inputAreAllInputsValid;
}

abstract class LoginViewModelOutputs {
  Stream<bool> get outputIsUserNameValid;
  Stream<bool> get outputIsPasswordValid;
  Stream<bool> get outputAreAllInputsValid;
}
