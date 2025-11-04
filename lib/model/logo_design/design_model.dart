class DesignModel {
  final int id;
  final String image;

  DesignModel({required this.id, required this.image});

  factory DesignModel.fromJson(Map<String, dynamic> json) {
    return DesignModel(
      id: json['id'],
      image: json['image'],
    );
  }
  Map<String, dynamic> toJson() => {
        'id': id,
        'image': image,
      };
}
