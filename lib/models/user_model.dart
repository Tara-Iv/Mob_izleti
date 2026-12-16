class UserModel {
  final String id;
  final String name;
  final String email;
  // Lozinku čuvamo samo dok nema backend-a (za probnu prijavu).
  // Server je čuva šifrovanu i nikad je ne vraća aplikaciji.
  final String password;
  final bool isAdmin;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.password = "",
    this.isAdmin = false,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["_id"].toString(),
      name: json["name"],
      email: json["email"],
      password: json["password"] ?? "",
      isAdmin: json["isAdmin"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {"_id": id, "name": name, "email": email, "isAdmin": isAdmin};
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? password,
    bool? isAdmin,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      isAdmin: isAdmin ?? this.isAdmin,
    );
  }
}