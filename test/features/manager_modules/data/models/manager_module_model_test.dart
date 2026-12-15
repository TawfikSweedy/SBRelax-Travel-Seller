import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/data/models/manager_module_model.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/entities/manager_module_entity.dart';

void main() {
  test('parses type, access and count', () {
    final model = ManagerModuleModel.fromJson(const <String, dynamic>{
      'type': 'roles_permissions',
      'access': 'read',
      'pending_count': 4,
    });
    expect(model?.type, ManagerModuleType.rolesPermissions);
    expect(model?.access, ModuleAccess.read);
    expect(model?.pendingCount, 4);
  });

  test('write access is the default', () {
    final model = ManagerModuleModel.fromJson(
      const <String, dynamic>{'type': 'e_visas'},
    );
    expect(model?.access, ModuleAccess.writeReply);
    expect(model?.pendingCount, 0);
  });

  test('an unknown module is skipped', () {
    expect(
      ManagerModuleModel.fromJson(const <String, dynamic>{'type': 'x'}),
      isNull,
    );
  });
}
