part of 'settings_bloc.dart';

abstract class SettingsState extends Equatable {
  const SettingsState();

  @override
  List<Object?> get props => [];
}

class SettingsInitialState extends SettingsState {
  const SettingsInitialState();
}

class SettingsLoadingState extends SettingsState {
  const SettingsLoadingState();
}

class SettingsLoadedState extends SettingsState {
  final AppSettings settings;

  const SettingsLoadedState(this.settings);

  @override
  List<Object> get props => [settings];
}

class SettingsErrorState extends SettingsState {
  final String message;

  const SettingsErrorState(this.message);

  @override
  List<Object> get props => [message];
}

class SettingsUpdatingState extends SettingsState {
  final AppSettings settings;

  const SettingsUpdatingState(this.settings);

  @override
  List<Object> get props => [settings];
}

class SettingsExportingState extends SettingsState {
  const SettingsExportingState();
}

class SettingsExportedState extends SettingsState {
  final String filePath;

  const SettingsExportedState(this.filePath);

  @override
  List<Object> get props => [filePath];
}

class SettingsImportingState extends SettingsState {
  const SettingsImportingState();
}

class SettingsImportedState extends SettingsState {
  final AppSettings settings;

  const SettingsImportedState(this.settings);

  @override
  List<Object> get props => [settings];
}
