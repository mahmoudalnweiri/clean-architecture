import 'dart:async';

import 'package:clean_archiricture_app/domain/entities/slider_entity.dart';
import 'package:clean_archiricture_app/presentation/base/base_view_model.dart';
import 'package:clean_archiricture_app/presentation/resources/assets_manager.dart';
import 'package:clean_archiricture_app/presentation/resources/strings_manager.dart';

class OnboardingViewModel
    implements
        BaseViewModel,
        OnboardingViewModelInputs,
        OnboardingViewModelOutputs {
  final StreamController<SliderViewObject> _onboardingStreamController =
      StreamController<SliderViewObject>();
  late final List<SliderEntity> _list;
  int _currentIndex = 0;

  @override
  void dispose() {
    _onboardingStreamController.close();
  }

  @override
  void start() {
    _list = _getSliderData();
    _postDataToView();
  }

  @override
  int getNextIndex() {
    int newIndex = ++_currentIndex;
    if (_currentIndex == _list.length) {
      newIndex = 0;
    }
    return newIndex;
  }

  @override
  int getPreviousIndex() {
    int newIndex = --_currentIndex;
    if (_currentIndex == -1) {
      newIndex = _list.length - 1;
    }
    return newIndex;
  }

  @override
  void onPageChanged(int index) {
    _currentIndex = index;
    _postDataToView();
  }

  @override
  Sink<SliderViewObject> get inputSliderViewObject =>
      _onboardingStreamController.sink;

  @override
  Stream<SliderViewObject> get outputSliderViewObject =>
      _onboardingStreamController.stream.map(
        (sliderViewObject) => sliderViewObject,
      );

  List<SliderEntity> _getSliderData() => [
    SliderEntity(
      title: AppStrings.onBoardingTitle1,
      subTitle: AppStrings.onBoardingSubTitle1,
      imagePath: ImageAssets.onboardingLogo1,
    ),
    SliderEntity(
      title: AppStrings.onBoardingSubTitle2,
      subTitle: AppStrings.onBoardingSubTitle2,
      imagePath: ImageAssets.onboardingLogo2,
    ),
    SliderEntity(
      title: AppStrings.onBoardingTitle3,
      subTitle: AppStrings.onBoardingSubTitle3,
      imagePath: ImageAssets.onboardingLogo3,
    ),
    SliderEntity(
      title: AppStrings.onBoardingTitle4,
      subTitle: AppStrings.onBoardingSubTitle4,
      imagePath: ImageAssets.onboardingLogo4,
    ),
  ];

  void _postDataToView() {
    inputSliderViewObject.add(
      SliderViewObject(
        sliderEntity: _list[_currentIndex],
        numOfSliders: _list.length,
        currentIndex: _currentIndex,
      ),
    );
  }
}

// ***************************************************************************** //

abstract class OnboardingViewModelInputs {
  int getPreviousIndex();
  int getNextIndex();
  void onPageChanged(int index);

  // stream controller input
  Sink<SliderViewObject> get inputSliderViewObject;
}

// ***************************************************************************** //

abstract class OnboardingViewModelOutputs {
  Stream<SliderViewObject> get outputSliderViewObject;
}
