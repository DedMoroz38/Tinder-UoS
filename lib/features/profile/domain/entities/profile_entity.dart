class ProfileImageEntity {
  final int id;
  final String url;

  const ProfileImageEntity({required this.id, required this.url});
}

class ProfileEntity {
  final int id;
  final String name;
  final String email;
  final List<ProfileImageEntity> images;

  const ProfileEntity({
    required this.id,
    required this.email,
    required this.name,
    required this.images,
  });
}