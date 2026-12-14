import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/seller_profile.dart';

// TODO(backend): confirm the profile field names.
class SellerProfileModel extends SellerProfile {
  const SellerProfileModel({
    required super.fullName,
    required super.email,
    required super.phone,
    required super.companyName,
    required super.role,
    required super.isVerifiedPartner,
    super.memberSince,
  });

  factory SellerProfileModel.fromJson(Map<String, dynamic> json) {
    final first = json['firstName']?.toString() ?? '';
    final last = json['lastName']?.toString() ?? '';
    final fullName = json['fullName']?.toString() ?? '$first $last'.trim();
    return SellerProfileModel(
      fullName: fullName,
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      companyName: json['companyName']?.toString() ?? '',
      role: json['role']?.toString() ?? 'agent',
      isVerifiedPartner: json['isVerifiedPartner'] == true,
      memberSince: DateTime.tryParse(json['memberSince']?.toString() ?? ''),
    );
  }
}
