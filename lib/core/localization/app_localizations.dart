import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';
import 'dart:convert';
import 'package:flutter/services.dart';

class AppLocalizations {
  static const List<Locale> supportedLocales = [
    Locale('en', 'US'), // English
    Locale('ar', 'SA'), // Arabic
  ];

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = [
    AppLocalizationsDelegate(),
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  final Locale locale;
  late Map<String, String> _localizedStrings;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  Future<bool> load() async {
    String jsonString = await rootBundle.loadString(
      'assets/translations/${locale.languageCode}.json',
    );
    Map<String, dynamic> jsonMap = json.decode(jsonString);

    _localizedStrings = jsonMap.map((key, value) {
      return MapEntry(key, value.toString());
    });

    return true;
  }

  String translate(String key) {
    return _localizedStrings[key] ?? key;
  }

  // App-specific translations
  String get appName => translate('app_name');
  String get dashboard => translate('dashboard');
  String get timeTracking => translate('time_tracking');
  String get projects => translate('projects');
  String get reports => translate('reports');
  String get analytics => translate('analytics');
  String get settings => translate('settings');
  String get screenshots => translate('screenshots');
  
  // Time tracking
  String get startTracking => translate('start_tracking');
  String get stopTracking => translate('stop_tracking');
  String get pauseTracking => translate('pause_tracking');
  String get resumeTracking => translate('resume_tracking');
  String get currentSession => translate('current_session');
  String get totalTime => translate('total_time');
  String get activeTime => translate('active_time');
  String get idleTime => translate('idle_time');
  
  // Projects
  String get createProject => translate('create_project');
  String get editProject => translate('edit_project');
  String get deleteProject => translate('delete_project');
  String get projectName => translate('project_name');
  String get projectDescription => translate('project_description');
  String get projectColor => translate('project_color');
  String get noProjects => translate('no_projects');
  
  // Reports
  String get generateReport => translate('generate_report');
  String get exportReport => translate('export_report');
  String get dailyReport => translate('daily_report');
  String get weeklyReport => translate('weekly_report');
  String get monthlyReport => translate('monthly_report');
  String get customRange => translate('custom_range');
  String get from => translate('from');
  String get to => translate('to');
  
  // Analytics
  String get productivityTrends => translate('productivity_trends');
  String get applicationUsage => translate('application_usage');
  String get clickAnalytics => translate('click_analytics');
  String get mouseMovements => translate('mouse_movements');
  String get peakHours => translate('peak_hours');
  String get distractions => translate('distractions');
  
  // Settings
  String get generalSettings => translate('general_settings');
  String get themeSettings => translate('theme_settings');
  String get languageSettings => translate('language_settings');
  String get privacySettings => translate('privacy_settings');
  String get screenshotSettings => translate('screenshot_settings');
  String get exportSettings => translate('export_settings');
  String get lightMode => translate('light_mode');
  String get darkMode => translate('dark_mode');
  String get systemMode => translate('system_mode');
  String get customTheme => translate('custom_theme');
  
  // Common
  String get save => translate('save');
  String get cancel => translate('cancel');
  String get delete => translate('delete');
  String get edit => translate('edit');
  String get create => translate('create');
  String get confirm => translate('confirm');
  String get yes => translate('yes');
  String get no => translate('no');
  String get ok => translate('ok');
  String get error => translate('error');
  String get warning => translate('warning');
  String get success => translate('success');
  String get loading => translate('loading');
  String get refresh => translate('refresh');
  String get search => translate('search');
  String get filter => translate('filter');
  String get sort => translate('sort');
  String get today => translate('today');
  String get yesterday => translate('yesterday');
  String get thisWeek => translate('this_week');
  String get thisMonth => translate('this_month');
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales
        .map((e) => e.languageCode)
        .contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    AppLocalizations localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
