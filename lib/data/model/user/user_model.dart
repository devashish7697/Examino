class UserModel {
  final int id;
  final String username;
  final String name;
  final String email;
  final List<String> roles;
  final String? createdAt;
  final String? updatedAt;

  UserModel({
    required this.id,
    required this.username,
    required this.name,
    required this.email,
    required this.roles,
    this.createdAt,
    this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'] as int,
    username: json['username'] as String,
    name: json['name'] as String,
    email: json['email'] as String,
    roles: List<String>.from(json['roles'] ?? []),
    createdAt: json['createdAt'] as String?,
    updatedAt: json['updatedAt'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'username': username,
    'name': name,
    'email': email,
    'roles': roles,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
  };
}
