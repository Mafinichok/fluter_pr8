class UserModel {
  final String name;

  const UserModel({required this.name});

  UserModel copyWith({String? name}) {
    return UserModel(
      name: name ?? this.name,
    );
  }
}