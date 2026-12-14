class SignUpRequestModel {
  const SignUpRequestModel({
    required this.firstName,
    required this.lastName,
    required this.companyName,
    required this.phone,
    required this.email,
    required this.password,
    required this.role,
  });

  final String firstName;
  final String lastName;
  final String companyName;
  final String phone;
  final String email;
  final String password;
  final String role;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'firstName': firstName,
        'lastName': lastName,
        'companyName': companyName,
        'phone': phone,
        'email': email,
        'password': password,
        'role': role,
      };
}
