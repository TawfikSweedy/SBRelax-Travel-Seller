import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/storage/local_storage_service.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit({required ILocalStorageService localStorageService})
      : _localStorageService = localStorageService,
        super(Locale(_readSavedLocale(localStorageService)));

  final ILocalStorageService _localStorageService;

  static String _readSavedLocale(ILocalStorageService localStorageService) {
    final saved = localStorageService.getString(AppConstants.localeKey);
    if (saved == AppConstants.arabicLocale ||
        saved == AppConstants.defaultLocale) {
      return saved!;
    }
    return AppConstants.defaultLocale;
  }

  Future<void> setLocale(Locale locale) async {
    final code = locale.languageCode;
    if (code != AppConstants.defaultLocale &&
        code != AppConstants.arabicLocale) {
      return;
    }
    await _localStorageService.setString(AppConstants.localeKey, code);
    emit(Locale(code));
  }

  Future<void> toggleLocale() {
    final nextCode = state.languageCode == AppConstants.defaultLocale
        ? AppConstants.arabicLocale
        : AppConstants.defaultLocale;
    return setLocale(Locale(nextCode));
  }
}
