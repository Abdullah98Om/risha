class CommunityModel {
  final int id;

  String image, title, description, link, createAt;

  CommunityModel(
      {required this.id,
      required this.image,
      required this.title,
      required this.description,
      required this.link,
      required this.createAt});

  factory CommunityModel.fromJson(Map<String, dynamic> json) {
    return CommunityModel(
      id: json['id'],
      image: json['image'],
      title: json['title'],
      description: json['description'],
      link: json['link'],
      createAt: json['createAt'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'image': image,
        'title': title,
        'description': description,
        'link': link,
        'createAt': createAt
      };
}
