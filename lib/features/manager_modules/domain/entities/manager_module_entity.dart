import 'package:equatable/equatable.dart';

enum ManagerModuleType {
  flightBookings,
  eVisas,
  businessSetup,
  hotelListings,
  carListings,
  touristTrips,
  messages,
  newsletter,
  rolesPermissions,
}

/// What the signed-in admin may do in a module.
enum ModuleAccess { writeReply, read }

class ManagerModuleEntity extends Equatable {
  const ManagerModuleEntity({
    required this.type,
    required this.access,
    this.pendingCount = 0,
  });

  final ManagerModuleType type;
  final ModuleAccess access;
  final int pendingCount;

  @override
  List<Object?> get props => <Object?>[type, access, pendingCount];
}
