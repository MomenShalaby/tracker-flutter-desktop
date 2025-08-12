import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';

part 'settings_event.dart';
part 'settings_state.dart';

@injectable
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsRepository _settingsRepository;

  SettingsBloc(this._settingsRepository) : super(const SettingsInitialState()) {
    on<LoadSettingsEvent>(_onLoadSettings);
    on<UpdateThemeModeEvent>(_onUpdateThemeMode);
    on<UpdateLocaleEvent>(_onUpdateLocale);
    on<UpdateCustomThemeEvent>(_onUpdateCustomTheme);
    on<UpdateScreenshotIntervalEvent>(_onUpdateScreenshotInterval);
    on<UpdateIdleThresholdEvent>(_onUpdateIdleThreshold);
    on<UpdateTrackingEnabledEvent>(_onUpdateTrackingEnabled);
    on<UpdateScreenshotsEnabledEvent>(_onUpdateScreenshotsEnabled);
    on<ResetSettingsEvent>(_onResetSettings);
    on<ExportSettingsEvent>(_onExportSettings);
    on<ImportSettingsEvent>(_onImportSettings);
  }

  Future<void> _onLoadSettings(
    LoadSettingsEvent event,
    Emitter<SettingsState> emit,
  ) async {
    emit(const SettingsLoadingState());
    
    final result = await _settingsRepository.getSettings();
    
    result.fold(
      (failure) => emit(SettingsErrorState(failure.toString())),
      (settings) => emit(SettingsLoadedState(settings)),
    );
  }

  Future<void> _onUpdateThemeMode(
    UpdateThemeModeEvent event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoadedState) {
      final currentState = state as SettingsLoadedState;
      final updatedSettings = currentState.settings.copyWith(
        themeMode: event.themeMode,
      );
      
      emit(SettingsUpdatingState(updatedSettings));
      
      final result = await _settingsRepository.saveSettings(updatedSettings);
      
      result.fold(
        (failure) => emit(SettingsErrorState(failure.toString())),
        (_) => emit(SettingsLoadedState(updatedSettings)),
      );
    }
  }

  Future<void> _onUpdateLocale(
    UpdateLocaleEvent event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoadedState) {
      final currentState = state as SettingsLoadedState;
      final updatedSettings = currentState.settings.copyWith(
        locale: event.locale,
      );
      
      emit(SettingsUpdatingState(updatedSettings));
      
      final result = await _settingsRepository.saveSettings(updatedSettings);
      
      result.fold(
        (failure) => emit(SettingsErrorState(failure.toString())),
        (_) => emit(SettingsLoadedState(updatedSettings)),
      );
    }
  }

  Future<void> _onUpdateCustomTheme(
    UpdateCustomThemeEvent event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoadedState) {
      final currentState = state as SettingsLoadedState;
      final updatedSettings = currentState.settings.copyWith(
        customTheme: event.customTheme,
      );
      
      emit(SettingsUpdatingState(updatedSettings));
      
      final result = await _settingsRepository.saveSettings(updatedSettings);
      
      result.fold(
        (failure) => emit(SettingsErrorState(failure.toString())),
        (_) => emit(SettingsLoadedState(updatedSettings)),
      );
    }
  }

  Future<void> _onUpdateScreenshotInterval(
    UpdateScreenshotIntervalEvent event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoadedState) {
      final currentState = state as SettingsLoadedState;
      final updatedSettings = currentState.settings.copyWith(
        screenshotInterval: event.interval,
      );
      
      emit(SettingsUpdatingState(updatedSettings));
      
      final result = await _settingsRepository.saveSettings(updatedSettings);
      
      result.fold(
        (failure) => emit(SettingsErrorState(failure.toString())),
        (_) => emit(SettingsLoadedState(updatedSettings)),
      );
    }
  }

  Future<void> _onUpdateIdleThreshold(
    UpdateIdleThresholdEvent event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoadedState) {
      final currentState = state as SettingsLoadedState;
      final updatedSettings = currentState.settings.copyWith(
        idleThreshold: event.threshold,
      );
      
      emit(SettingsUpdatingState(updatedSettings));
      
      final result = await _settingsRepository.saveSettings(updatedSettings);
      
      result.fold(
        (failure) => emit(SettingsErrorState(failure.toString())),
        (_) => emit(SettingsLoadedState(updatedSettings)),
      );
    }
  }

  Future<void> _onUpdateTrackingEnabled(
    UpdateTrackingEnabledEvent event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoadedState) {
      final currentState = state as SettingsLoadedState;
      final updatedSettings = currentState.settings.copyWith(
        trackingEnabled: event.enabled,
      );
      
      emit(SettingsUpdatingState(updatedSettings));
      
      final result = await _settingsRepository.saveSettings(updatedSettings);
      
      result.fold(
        (failure) => emit(SettingsErrorState(failure.toString())),
        (_) => emit(SettingsLoadedState(updatedSettings)),
      );
    }
  }

  Future<void> _onUpdateScreenshotsEnabled(
    UpdateScreenshotsEnabledEvent event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoadedState) {
      final currentState = state as SettingsLoadedState;
      final updatedSettings = currentState.settings.copyWith(
        screenshotsEnabled: event.enabled,
      );
      
      emit(SettingsUpdatingState(updatedSettings));
      
      final result = await _settingsRepository.saveSettings(updatedSettings);
      
      result.fold(
        (failure) => emit(SettingsErrorState(failure.toString())),
        (_) => emit(SettingsLoadedState(updatedSettings)),
      );
    }
  }

  Future<void> _onResetSettings(
    ResetSettingsEvent event,
    Emitter<SettingsState> emit,
  ) async {
    emit(const SettingsLoadingState());
    
    final result = await _settingsRepository.resetSettings();
    
    result.fold(
      (failure) => emit(SettingsErrorState(failure.toString())),
      (_) async {
        final settingsResult = await _settingsRepository.getSettings();
        settingsResult.fold(
          (failure) => emit(SettingsErrorState(failure.toString())),
          (settings) => emit(SettingsLoadedState(settings)),
        );
      },
    );
  }

  Future<void> _onExportSettings(
    ExportSettingsEvent event,
    Emitter<SettingsState> emit,
  ) async {
    emit(const SettingsExportingState());
    
    final result = await _settingsRepository.exportSettings(event.filePath);
    
    result.fold(
      (failure) => emit(SettingsErrorState(failure.toString())),
      (_) => emit(SettingsExportedState(event.filePath)),
    );
  }

  Future<void> _onImportSettings(
    ImportSettingsEvent event,
    Emitter<SettingsState> emit,
  ) async {
    emit(const SettingsImportingState());
    
    final result = await _settingsRepository.importSettings(event.filePath);
    
    result.fold(
      (failure) => emit(SettingsErrorState(failure.toString())),
      (settings) => emit(SettingsImportedState(settings)),
    );
  }
}
