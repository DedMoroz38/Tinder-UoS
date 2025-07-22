class CardModel {
  final String email;
  final int id;
  final List<String> images;
  final String username;

  CardModel({
    required this.email,
    required this.id,
    required this.images,
    required this.username,
  });

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      email: json['email'] as String,
      id: json['id'] as int,
      images: (json['images'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      username: json['username'] as String,
    );
  }
} 