class ProfileImageModel {
  final int id;
  final String url;

  const ProfileImageModel({required this.id, required this.url});

  factory ProfileImageModel.fromJson(Map<String, dynamic> json) {
    return ProfileImageModel(
      id: json['id'],
      url: json['url'],
    );
  }
}

class ProfileModel {
  final int id;
  final String name;
  final String email;
  final List<ProfileImageModel> images;

  const ProfileModel({required this.id, required this.name, required this.email, required this.images});

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      images: (json['images'] as List<dynamic>?)
          ?.map((imageJson) => ProfileImageModel.fromJson(imageJson))
          .toList() ?? [],
    );
  }
}