import 'package:equatable/equatable.dart';

/// A message the seller sends to the SB Relax Travel team.
class ContactMessage extends Equatable {
  const ContactMessage({
    required this.name,
    required this.email,
    required this.message,
    this.phone = '',
    this.subject = '',
  });

  final String name;
  final String email;
  final String phone;
  final String subject;
  final String message;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'name': name,
        'email': email,
        if (phone.isNotEmpty) 'phone': phone,
        if (subject.isNotEmpty) 'subject': subject,
        'message': message,
      };

  @override
  List<Object?> get props => <Object?>[name, email, phone, subject, message];
}
