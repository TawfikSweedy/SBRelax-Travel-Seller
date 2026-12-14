import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/app/bloc/locale_cubit.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/storage/local_storage_service.dart';

class MockLocalStorageService extends Mock implements ILocalStorageService {}

void main() {
  late MockLocalStorageService localStorage;

  setUp(() {
    localStorage = MockLocalStorageService();
    when(() => localStorage.getString(AppConstants.localeKey)).thenReturn(null);
    when(() => localStorage.setString(AppConstants.localeKey, any()))
        .thenAnswer((_) async => true);
  });

  group('LocaleCubit', () {
    test('initial state defaults to en when nothing is saved', () {
      final cubit = LocaleCubit(localStorageService: localStorage);
      expect(cubit.state, const Locale('en'));
    });

    test('initial state restores saved locale', () {
      when(() => localStorage.getString(AppConstants.localeKey))
          .thenReturn(AppConstants.arabicLocale);
      final cubit = LocaleCubit(localStorageService: localStorage);
      expect(cubit.state, const Locale('ar'));
    });

    blocTest<LocaleCubit, Locale>(
      'emits [Locale(ar)] and persists when setLocale(ar) is called',
      build: () => LocaleCubit(localStorageService: localStorage),
      act: (cubit) => cubit.setLocale(const Locale('ar')),
      expect: () => const <Locale>[Locale('ar')],
      verify: (_) {
        verify(
          () => localStorage.setString(
            AppConstants.localeKey,
            AppConstants.arabicLocale,
          ),
        ).called(1);
      },
    );

    blocTest<LocaleCubit, Locale>(
      'toggleLocale switches from en to ar',
      build: () => LocaleCubit(localStorageService: localStorage),
      act: (cubit) => cubit.toggleLocale(),
      expect: () => const <Locale>[Locale('ar')],
    );
  });
}
