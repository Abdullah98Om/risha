class OptionProductModel {
  final int id;
  final String name;
  final String type;

  OptionProductModel({
    required this.id,
    required this.name,
    required this.type,
  });

  factory OptionProductModel.fromJson(Map<String, dynamic> json) {
    return OptionProductModel(
      id: json['id'],
      name: json['name'],
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
    };
  }
}
