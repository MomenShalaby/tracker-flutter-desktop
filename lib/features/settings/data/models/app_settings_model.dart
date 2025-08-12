import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/app_settings.dart';

part 'app_settings_model.g.dart';

@HiveType(typeId: 4)
@JsonSerializable()
class AppSettingsModel extends AppSettings {
  @HiveField(0)
  final int themeModeIndex;

  @HiveField(1)
  final String localeLanguageCode;

  @HiveField(2)
  final String localeCountryCode;

  @HiveField(3)
  final Map<String, dynamic>? customThemeData;

  @HiveField(4)
  @override
  final int screenshotInterval;

  @HiveField(5)
  @override
  final int idleThreshold;

  @HiveField(6)
  @override
  final bool trackingEnabled;

  @HiveField(7)
  @override
  final bool screenshotsEnabled;

  @HiveField(8)
  @override
  final double screenshotQuality;

  @HiveField(9)
  @override
  final bool autoStartTracking;

  @HiveField(10)
  @override
  final bool notificationsEnabled;

  @HiveField(11)
  @override
  final String defaultProjectId;

  @HiveField(12)
  @override
  final Map<String, dynamic> metadata;

  const AppSettingsModel({
    this.themeModeIndex = 0, // ThemeMode.system
    this.localeLanguageCode = 'en',
    this.localeCountryCode = 'US',
    this.customThemeData,
    this.screenshotInterval = 10,
    this.idleThreshold = 5,
    this.trackingEnabled = true,
    this.screenshotsEnabled = true,
    this.screenshotQuality = 0.8,
    this.autoStartTracking = false,
    this.notificationsEnabled = true,
    this.defaultProjectId = '',
    this.metadata = const {},
  }) : super(
          themeMode: ThemeMode.values[themeModeIndex],
          locale: Locale(localeLanguageCode, localeCountryCode),
          customTheme: customThemeData != null
              ? CustomThemeData.fromJson(customThemeData)
              : null,
          screenshotInterval: screenshotInterval,
          idleThreshold: idleThreshold,
          trackingEnabled: trackingEnabled,
          screenshotsEnabled: screenshotsEnabled,
          screenshotQuality: screenshotQuality,
          autoStartTracking: autoStartTracking,
          notificationsEnabled: notificationsEnabled,
          defaultProjectId: defaultProjectId,
          metadata: metadata,
        );

  factory AppSettingsModel.fromEntity(AppSettings entity) {
    return AppSettingsModel(
      themeModeIndex: entity.themeMode.index,
      localeLanguageCode: entity.locale.languageCode,
      localeCountryCode: entity.locale.countryCode ?? '',
      customThemeData: entity.customTheme?.toJson(),
      screenshotInterval: entity.screenshotInterval,
      idleThreshold: entity.idleThreshold,
      trackingEnabled: entity.trackingEnabled,
      screenshotsEnabled: entity.screenshotsEnabled,
      screenshotQuality: entity.screenshotQuality,
      autoStartTracking: entity.autoStartTracking,
      notificationsEnabled: entity.notificationsEnabled,
      defaultProjectId: entity.defaultProjectId,
      metadata: entity.metadata,
    );
  }

  AppSettings toEntity() {
    return AppSettings(
      themeMode: ThemeMode.values[themeModeIndex],
      locale: Locale(localeLanguageCode, localeCountryCode),
      customTheme: customThemeData != null
          ? CustomThemeData.fromJson(customThemeData!)
          : null,
      screenshotInterval: screenshotInterval,
      idleThreshold: idleThreshold,
      trackingEnabled: trackingEnabled,
      screenshotsEnabled: screenshotsEnabled,
      screenshotQuality: screenshotQuality,
      autoStartTracking: autoStartTracking,
      notificationsEnabled: notificationsEnabled,
      defaultProjectId: defaultProjectId,
      metadata: metadata,
    );
  }

  factory AppSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsModelFromJson(json);

  Map<String, dynamic> toJson() => _$AppSettingsModelToJson(this);

  @override
  AppSettingsModel copyWith({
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
    return AppSettingsModel(
      themeModeIndex: themeMode?.index ?? themeModeIndex,
      localeLanguageCode: locale?.languageCode ?? localeLanguageCode,
      localeCountryCode: locale?.countryCode ?? localeCountryCode,
      customThemeData: customTheme?.toJson() ?? customThemeData,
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
}
