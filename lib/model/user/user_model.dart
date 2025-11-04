class UserModel {
  final int id;

  final String username, firstName, lastName, email, phone, image;

  final bool isActive, verified;

  final DateTime createAt;

  UserModel(
      {required this.id,
      required this.username,
      required this.firstName,
      required this.lastName,
      required this.email,
      required this.createAt,
      required this.phone,
      required this.image,
      required this.isActive,
      required this.verified});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
        id: json['id'],
        username: json['username'],
        firstName: json['first_name'],
        lastName: json['last_name'],
        email: json['email'],
        // lat: json['lat'],
        // lang: json['lang'],
        phone: json['phone'],
        createAt: json['createAt'] != null
            ? DateTime.parse(json['createAt'])
            : DateTime.now(),
        image: json['image'] ?? "",
        verified: json['verified'],
        isActive: json['is_active']);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      // 'lat': lat,
      // 'lang': lang,
      'createAt': createAt.toIso8601String(),
      'phone': phone,
      'image': image,
      'verified': verified,
      'is_active': isActive
    };
  }

  UserModel copyWith(
      {String? firstName, String? lastName, String? phone, String? image}) {
    return UserModel(
      id: id,
      username: username,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email,
      createAt: createAt,
      phone: phone ?? this.phone,
      image: image ?? this.image,
      isActive: isActive,
      verified: verified,
    );
  }
}
