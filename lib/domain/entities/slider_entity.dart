class SliderEntity {
  final String title;
  final String subTitle;
  final String imagePath;

  SliderEntity({
    required this.title,
    required this.subTitle,
    required this.imagePath,
  });
}

class SliderViewObject {
  final SliderEntity sliderEntity;
  final int numOfSliders;
  final int currentIndex;

  SliderViewObject({
    required this.sliderEntity,
    required this.numOfSliders,
    required this.currentIndex,
  });
}
