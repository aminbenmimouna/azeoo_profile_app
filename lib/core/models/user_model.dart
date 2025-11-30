class UserModel {
  final int id;
  final String firstName;
  final String lastName;
  final String? avatarUrl;

  UserModel(
      {required this.id,
      required this.firstName,
      required this.lastName,
      this.avatarUrl});

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? 0,
      firstName: map['firstName'] ?? map['prenom'] ?? (map['first_name'] ?? ''),
      lastName: map['lastName'] ?? map['nom'] ?? (map['last_name'] ?? ''),
      avatarUrl:
          map['picture'].length != 0 ? map['picture'][0]['url'] ?? null : null,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'firstName': firstName,
        'lastName': lastName,
        'avatarUrl': avatarUrl,
      };
}
