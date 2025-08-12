part of 'settings_bloc.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

class LoadSettingsEvent extends SettingsEvent {
  const LoadSettingsEvent();
}

class UpdateThemeModeEvent extends SettingsEvent {
  final ThemeMode themeMode;

  const UpdateThemeModeEvent(this.themeMode);

  @override
  List<Object> get props => [themeMode];
}

class UpdateLocaleEvent extends SettingsEvent {
  final Locale locale;

  const UpdateLocaleEvent(this.locale);

  @override
  List<Object> get props => [locale];
}

class UpdateCustomThemeEvent extends SettingsEvent {
  final CustomThemeData customTheme;

  const UpdateCustomThemeEvent(this.customTheme);

  @override
  List<Object> get props => [customTheme];
}

class UpdateScreenshotIntervalEvent extends SettingsEvent {
  final int interval;

  const UpdateScreenshotIntervalEvent(this.interval);

  @override
  List<Object> get props => [interval];
}

class UpdateIdleThresholdEvent extends SettingsEvent {
  final int threshold;

  const UpdateIdleThresholdEvent(this.threshold);

  @override
  List<Object> get props => [threshold];
}

class UpdateTrackingEnabledEvent extends SettingsEvent {
  final bool enabled;

  const UpdateTrackingEnabledEvent(this.enabled);

  @override
  List<Object> get props => [enabled];
}

class UpdateScreenshotsEnabledEvent extends SettingsEvent {
  final bool enabled;

  const UpdateScreenshotsEnabledEvent(this.enabled);

  @override
  List<Object> get props => [enabled];
}

class ResetSettingsEvent extends SettingsEvent {
  const ResetSettingsEvent();
}

class ExportSettingsEvent extends SettingsEvent {
  final String filePath;

  const ExportSettingsEvent(this.filePath);

  @override
  List<Object> get props => [filePath];
}

class ImportSettingsEvent extends SettingsEvent {
  final String filePath;

  const ImportSettingsEvent(this.filePath);

  @override
  List<Object> get props => [filePath];
}
