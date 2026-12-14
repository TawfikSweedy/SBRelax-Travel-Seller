class SignInRequestModel {
  const SignInRequestModel({
    required this.email,
    required this.password,
    required this.role,
  });

  final String email;
  final String password;
  final String role;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'email': email,
        'password': password,
        'role': role,
      };
}
