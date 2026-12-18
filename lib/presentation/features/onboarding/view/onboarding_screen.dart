import 'package:clean_archiricture_app/domain/entities/slider_entity.dart';
import 'package:clean_archiricture_app/presentation/features/onboarding/view_model/onboarding_view_model.dart';
import 'package:clean_archiricture_app/presentation/resources/assets_manager.dart';
import 'package:clean_archiricture_app/presentation/resources/color_manager.dart';
import 'package:clean_archiricture_app/presentation/resources/constants_manager.dart';
import 'package:clean_archiricture_app/presentation/resources/routes_manager.dart';
import 'package:clean_archiricture_app/presentation/resources/strings_manager.dart';
import 'package:clean_archiricture_app/presentation/resources/vlaues_manager.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  final OnboardingViewModel _viewModel = OnboardingViewModel();

  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  void _bind() {
    _viewModel.start();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<SliderViewObject>(
      stream: _viewModel.outputSliderViewObject,
      builder: (context, snapshot) =>
          _getContentWidget(context: context, sliderViewObject: snapshot.data),
    );
  }

  Widget _getContentWidget({
    required BuildContext context,
    required SliderViewObject? sliderViewObject,
  }) {
    if (sliderViewObject == null) return Container();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: ColorManager.white,
          statusBarBrightness: Brightness.dark,
        ),
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: sliderViewObject.numOfSliders,

        onPageChanged: _viewModel.onPageChanged,
        itemBuilder: (context, index) {
          final SliderEntity sliderEntity = sliderViewObject.sliderEntity;
          return Column(
            children: [
              const SizedBox(height: AppSize.s40),
              Padding(
                padding: const EdgeInsets.all(AppPadding.p8),
                child: Text(
                  sliderEntity.title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppPadding.p8),
                child: Text(
                  sliderEntity.subTitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              const SizedBox(height: AppSize.s60),
              SvgPicture.asset(sliderEntity.imagePath),
            ],
          );
        },
      ),
      bottomSheet: Container(
        color: ColorManager.white,
        height: AppSize.s100,
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, Routes.loginRoute);
                },
                child: Text(
                  AppStrings.skip,
                  textAlign: TextAlign.end,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),
            Container(
              color: ColorManager.primary,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () async {
                      await _pageController.animateToPage(
                        _viewModel.getPreviousIndex(),
                        duration: Duration(
                          milliseconds: AppConstants.sliderAnimationTime,
                        ),
                        curve: Curves.bounceInOut,
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(AppPadding.p14),
                      child: SizedBox(
                        height: AppSize.s20,
                        width: AppSize.s20,
                        child: SvgPicture.asset(ImageAssets.leftArrowIc),
                      ),
                    ),
                  ),
                  Row(
                    children: List.generate(
                      sliderViewObject.numOfSliders,
                      (index) => Padding(
                        padding: const EdgeInsets.all(AppPadding.p8),
                        child: index == sliderViewObject.currentIndex
                            ? SvgPicture.asset(ImageAssets.hollowCircleIc)
                            : SvgPicture.asset(ImageAssets.solidCircleIc),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      await _pageController.animateToPage(
                        _viewModel.getNextIndex(),
                        duration: Duration(
                          milliseconds: AppConstants.sliderAnimationTime,
                        ),
                        curve: Curves.bounceInOut,
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(AppPadding.p14),
                      child: SizedBox(
                        height: AppSize.s20,
                        width: AppSize.s20,
                        child: SvgPicture.asset(ImageAssets.rightArrowIc),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
