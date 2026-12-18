abstract class BaseViewModel implements BaseViewModelInputs, BaseViewModelOutputs {}

abstract class BaseViewModelInputs {
  void start();
}

abstract class BaseViewModelOutputs {
  void dispose();
}
