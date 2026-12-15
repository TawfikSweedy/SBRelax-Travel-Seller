import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/models/sign_in_request_model.dart';

class _MockDioClient extends Mock implements DioClient {}

void main() {
  final dataSource = AuthRemoteDataSourceImpl(dioClient: _MockDioClient());

  SignInRequestModel request(String email, String role) => SignInRequestModel(
        email: email,
        password: AuthRemoteDataSourceImpl.dummyPassword,
        role: role,
      );

  test('dummy manager signs in with the manager role', () async {
    final session = await dataSource.signIn(
      request(AuthRemoteDataSourceImpl.dummyManagerEmail, 'manager'),
    );
    expect(session.user.role, 'manager');
  });

  test('dummy agent signs in with the agent role', () async {
    final session = await dataSource.signIn(
      request(AuthRemoteDataSourceImpl.dummyEmail, 'agent'),
    );
    expect(session.user.role, 'agent');
  });

  test('a dummy account is refused under the other role', () async {
    expect(
      () => dataSource.signIn(
        request(AuthRemoteDataSourceImpl.dummyManagerEmail, 'agent'),
      ),
      throwsA(isA<ServerException>()),
    );
    expect(
      () => dataSource.signIn(
        request(AuthRemoteDataSourceImpl.dummyEmail, 'manager'),
      ),
      throwsA(isA<ServerException>()),
    );
  });

  test('home route follows the role', () {
    expect(
      AppRouter.homeRouteNameFor('manager'),
      AppRouter.managerMainTabBarRouteName,
    );
    expect(AppRouter.homeRouteNameFor('agent'), AppRouter.mainTabBarRouteName);
    expect(AppRouter.homeRouteNameFor(null), AppRouter.mainTabBarRouteName);
  });
}
