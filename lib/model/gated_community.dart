class UserGate {
  int? id;
  final String name;
  final String email;
  final String password;
  final String role;

  UserGate({
    this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "password": password,
    "role": role,
  };

  factory UserGate.fromMap(Map<String, dynamic> json) {
    return UserGate(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      password: json['password'],
      role: json['role'],
    );
  }
}
