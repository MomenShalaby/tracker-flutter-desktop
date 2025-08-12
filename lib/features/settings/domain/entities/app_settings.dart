import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class AppSettings extends Equatable {
  final ThemeMode themeMode;
  final Locale locale;
  final CustomThemeData? customTheme;
  final int screenshotInterval; // in minutes
  final int idleThreshold; // in minutes
  final bool trackingEnabled;
  final bool screenshotsEnabled;
  final double screenshotQuality; // 0.0 to 1.0
  final bool autoStartTracking;
  final bool notificationsEnabled;
  final String defaultProjectId;
  final Map<String, dynamic> metadata;

  const AppSettings({
    this.themeMode = ThemeMode.system,
    this.locale = const Locale('en', 'US'),
    this.customTheme,
    this.screenshotInterval = 10,
    this.idleThreshold = 5,
    this.trackingEnabled = true,
    this.screenshotsEnabled = true,
    this.screenshotQuality = 0.8,
    this.autoStartTracking = false,
    this.notificationsEnabled = true,
    this.defaultProjectId = '',
    this.metadata = const {},
  });

  AppSettings copyWith({
    ThemeMode? themeMode,
    Locale? locale,
    CustomThemeData? customTheme,
    int? screenshotInterval,
    int? idleThreshold,
    bool? trackingEnabled,
    bool? screenshotsEnabled,
    double? screenshotQuality,
    bool? autoStartTracking,
    bool? notificationsEnabled,
    String? defaultProjectId,
    Map<String, dynamic>? metadata,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
      customTheme: customTheme ?? this.customTheme,
      screenshotInterval: screenshotInterval ?? this.screenshotInterval,
      idleThreshold: idleThreshold ?? this.idleThreshold,
      trackingEnabled: trackingEnabled ?? this.trackingEnabled,
      screenshotsEnabled: screenshotsEnabled ?? this.screenshotsEnabled,
      screenshotQuality: screenshotQuality ?? this.screenshotQuality,
      autoStartTracking: autoStartTracking ?? this.autoStartTracking,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      defaultProjectId: defaultProjectId ?? this.defaultProjectId,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  List<Object?> get props => [
        themeMode,
        locale,
        customTheme,
        screenshotInterval,
        idleThreshold,
        trackingEnabled,
        screenshotsEnabled,
        screenshotQuality,
        autoStartTracking,
        notificationsEnabled,
        defaultProjectId,
        metadata,
      ];
}
