class User {
  final String username;
  final String password;
  final String name;
  final String nim;

  User({
    required this.username,
    required this.password,
    required this.name,
    required this.nim,
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
      'name': name,
      'nim': nim,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      username: json['username'] ?? '',
      password: json['password'] ?? '',
      name: json['name'] ?? '',
      nim: json['nim'] ?? '',
    );
  }
}
