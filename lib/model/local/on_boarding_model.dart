class OnBoardingModel {
  String image, title, description;
  OnBoardingModel(
      {required this.image, required this.title, required this.description});
  factory OnBoardingModel.fromJson(Map<String, dynamic> json) {
    return OnBoardingModel(
      image: json['image'],
      title: json['title'],
      description: json['description'],
    );
  }
}
