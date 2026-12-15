import 'package:bloc_test/bloc_test.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/core/network/target_country_scope.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/data/models/target_country_model.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/domain/entities/target_country_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/domain/usecases/get_target_countries_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_state.dart';

class _MockGetCountries extends Mock implements GetTargetCountriesUseCase {}

class _Handler extends RequestInterceptorHandler {
  RequestOptions? passed;

  @override
  void next(RequestOptions requestOptions) => passed = requestOptions;
}

const List<TargetCountryEntity> _countries = <TargetCountryEntity>[
  TargetCountryEntity(code: 'OM', name: 'Oman'),
];

Map<String, dynamic> _query(TargetCountryScope scope, RequestOptions o) {
  final handler = _Handler();
  TargetCountryInterceptor(scope: scope).onRequest(o, handler);
  return handler.passed!.queryParameters;
}

void main() {
  test('countries parse from a wrapped list and drop rows without a code', () {
    final list = targetCountriesFromJson(<String, dynamic>{
      'countries': <dynamic>[
        <String, dynamic>{'code': 'om', 'name': 'Oman'},
        <String, dynamic>{'iso': 'EG'},
        <String, dynamic>{'name': 'Nowhere'},
      ],
    });
    expect(
      list.map((c) => '${c.code}:${c.name}'),
      <String>['OM:Oman', 'EG:EG'],
    );
  });

  test('only admin GETs get the country, never the lookups', () {
    final scope = TargetCountryScope();
    expect(_query(scope, RequestOptions(path: '/admin/e-visas')), isEmpty);

    scope.code = 'OM';
    expect(
      _query(scope, RequestOptions(path: '/admin/e-visas')),
      <String, dynamic>{'country': 'OM'},
    );
    expect(
      _query(scope, RequestOptions(path: '/admin/e-visas', method: 'POST')),
      isEmpty,
    );
    expect(_query(scope, RequestOptions(path: '/admin/countries')), isEmpty);
    expect(_query(scope, RequestOptions(path: '/admin/team/a')), isEmpty);
    expect(_query(scope, RequestOptions(path: '/seller/home')), isEmpty);
    expect(
      _query(
        scope,
        RequestOptions(
          path: '/admin/e-visas',
          queryParameters: <String, dynamic>{'country': 'EG'},
        ),
      ),
      <String, dynamic>{'country': 'EG'},
    );
  });

  late _MockGetCountries getCountries;
  late TargetCountryScope scope;

  setUp(() {
    getCountries = _MockGetCountries();
    scope = TargetCountryScope();
    when(() => getCountries()).thenAnswer(
      (_) async => const Success<List<TargetCountryEntity>>(_countries),
    );
  });

  blocTest<TargetCountryBloc, TargetCountryState>(
    'picking a country updates the scope, and closing clears it',
    build: () => TargetCountryBloc(getCountries: getCountries, scope: scope),
    act: (bloc) => bloc
      ..add(const LoadTargetCountries())
      ..add(const TargetCountrySelected('OM')),
    expect: () => <TargetCountryState>[
      const TargetCountryState(status: TargetCountriesStatus.loading),
      const TargetCountryState(
        status: TargetCountriesStatus.loaded,
        countries: _countries,
      ),
      const TargetCountryState(
        status: TargetCountriesStatus.loaded,
        countries: _countries,
        selectedCode: 'OM',
      ),
    ],
    verify: (bloc) {
      expect(bloc.state.selected?.name, 'Oman');
      expect(scope.code, isNull, reason: 'close() resets the scope');
    },
  );
}
