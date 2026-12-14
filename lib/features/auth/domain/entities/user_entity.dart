import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  const UserEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
    this.companyName = '',
    this.phone = '',
  });

  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String role;
  final String companyName;
  final String phone;

  @override
  List<Object?> get props => <Object?>[
        id,
        firstName,
        lastName,
        email,
        role,
        companyName,
        phone,
      ];
}
