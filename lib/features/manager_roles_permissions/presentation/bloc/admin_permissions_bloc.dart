import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/usecases/roles_permissions_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_permissions_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_permissions_state.dart';

class AdminPermissionsBloc
    extends Bloc<AdminPermissionsEvent, AdminPermissionsState> {
  AdminPermissionsBloc({
    required GetAdminPermissionsUseCase getPermissions,
    required UpdateAdminPermissionsUseCase updatePermissions,
  })  : _getPermissions = getPermissions,
        _updatePermissions = updatePermissions,
        super(const AdminPermissionsState()) {
    on<LoadAdminPermissions>(_onLoad, transformer: droppable());
    on<JobTitleChanged>(_onJobTitle);
    on<AllowedCountryToggled>(_onCountry);
    on<AllCountriesToggled>(_onAllCountries);
    on<ModuleLevelChanged>(_onModuleLevel);
    on<SavePermissionsRequested>(_onSave, transformer: droppable());
  }

  final GetAdminPermissionsUseCase _getPermissions;
  final UpdateAdminPermissionsUseCase _updatePermissions;

  /// Edits are ignored on the read-only page and while saving.
  bool get _locked => !state.canEdit || state.isSaving;

  Future<void> _onLoad(
    LoadAdminPermissions event,
    Emitter<AdminPermissionsState> emit,
  ) async {
    emit(state.copyWith(status: AdminPermissionsStatus.loading));
    final result = await _getPermissions(event.adminId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AdminPermissionsStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
      (details) => emit(
        AdminPermissionsState(
          status: AdminPermissionsStatus.loaded,
          details: details,
          jobTitle: details.jobTitle,
          allowedCountryCodes: details.allowedCountryCodes,
          moduleLevels: <String, AccessLevel>{
            for (final m in details.modules) m.key: m.level,
          },
        ),
      ),
    );
  }

  void _onJobTitle(JobTitleChanged event, Emitter<AdminPermissionsState> emit) {
    if (_locked) return;
    emit(
      state.copyWith(
        jobTitle: event.jobTitle,
        inputError: () => state.inputError == PermissionsInputError.jobTitle
            ? null
            : state.inputError,
      ),
    );
  }

  void _onCountry(
    AllowedCountryToggled event,
    Emitter<AdminPermissionsState> emit,
  ) {
    if (_locked) return;
    final codes = Set<String>.of(state.allowedCountryCodes);
    if (!codes.remove(event.code)) codes.add(event.code);
    _emitCountries(codes, emit);
  }

  void _onAllCountries(
    AllCountriesToggled event,
    Emitter<AdminPermissionsState> emit,
  ) {
    if (_locked) return;
    _emitCountries(
      state.allCountriesSelected
          ? <String>{}
          : state.details!.countries.map((c) => c.code).toSet(),
      emit,
    );
  }

  void _emitCountries(Set<String> codes, Emitter<AdminPermissionsState> emit) {
    emit(
      state.copyWith(
        allowedCountryCodes: codes,
        inputError: () => state.inputError == PermissionsInputError.countries
            ? null
            : state.inputError,
      ),
    );
  }

  void _onModuleLevel(
    ModuleLevelChanged event,
    Emitter<AdminPermissionsState> emit,
  ) {
    if (_locked) return;
    emit(
      state.copyWith(
        moduleLevels: <String, AccessLevel>{
          ...state.moduleLevels,
          event.moduleKey: event.level,
        },
      ),
    );
  }

  Future<void> _onSave(
    SavePermissionsRequested event,
    Emitter<AdminPermissionsState> emit,
  ) async {
    final details = state.details;
    if (details == null || _locked) return;
    final jobTitle = state.jobTitle.trim();
    final inputError = jobTitle.isEmpty
        ? PermissionsInputError.jobTitle
        : state.allowedCountryCodes.isEmpty
            ? PermissionsInputError.countries
            : null;
    if (inputError != null) {
      emit(state.copyWith(inputError: () => inputError));
      return;
    }

    emit(state.copyWith(isSaving: true, saveError: () => null));
    final result = await _updatePermissions(
      details.admin.id,
      AdminPermissionsUpdate(
        jobTitle: jobTitle,
        allowedCountryCodes: state.allowedCountryCodes,
        moduleLevels: state.moduleLevels,
      ),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(isSaving: false, saveError: () => failure.message),
      ),
      (_) => emit(state.copyWith(isSaving: false, saved: true)),
    );
  }
}
