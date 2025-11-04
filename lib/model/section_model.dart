class SectionModel {
  final int id;
  final String name;
  final String image;
  final DateTime createAt;

  SectionModel({
    required this.id,
    required this.name,
    required this.image,
    required this.createAt,
  });

  factory SectionModel.fromJson(Map<String, dynamic> json) {
    return SectionModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      createAt: DateTime.parse(json['createAt']),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'createAt': createAt.toIso8601String(),
    };
  }
}
