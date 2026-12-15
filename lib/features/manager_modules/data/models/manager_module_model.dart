import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/entities/manager_module_entity.dart';

class ManagerModuleModel extends ManagerModuleEntity {
  const ManagerModuleModel({
    required super.type,
    required super.access,
    super.pendingCount,
  });

  /// Returns null for a module this app does not know.
  static ManagerModuleModel? fromJson(Map<String, dynamic> json) {
    final type = _types[json['type']];
    if (type == null) return null;
    return ManagerModuleModel(
      type: type,
      access: json['access'] == 'read'
          ? ModuleAccess.read
          : ModuleAccess.writeReply,
      pendingCount: (json['pending_count'] as num?)?.toInt() ?? 0,
    );
  }

  static const Map<String, ManagerModuleType> _types =
      <String, ManagerModuleType>{
    'flight_bookings': ManagerModuleType.flightBookings,
    'e_visas': ManagerModuleType.eVisas,
    'business_setup': ManagerModuleType.businessSetup,
    'hotel_listings': ManagerModuleType.hotelListings,
    'car_listings': ManagerModuleType.carListings,
    'tourist_trips': ManagerModuleType.touristTrips,
    'messages': ManagerModuleType.messages,
    'newsletter': ManagerModuleType.newsletter,
    'roles_permissions': ManagerModuleType.rolesPermissions,
  };
}
