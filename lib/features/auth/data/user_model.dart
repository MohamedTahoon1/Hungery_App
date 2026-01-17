class UserModel {
  final String name;
  final String email;
  final String password;
  final String? image;
  final String? visa;
  final String? token;

  UserModel({
    required this.name,
    required this.email,
    required this.password,
    this.image,
    this.token,
    this.visa,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json["name"] ?? "", 
      email: json["email"] ?? "", 
      password: json["password"] ?? "",
      token: json["token"] ?? "",
      image: json["image"] ?? "",
      visa: json["Visa"]?? "",
      );
  }
}
