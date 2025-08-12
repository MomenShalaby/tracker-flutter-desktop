class StorageKeys {
  static const String settingsBox = 'settings_box';
  static const String timeTrackingBox = 'time_tracking_box';
  static const String projectsBox = 'projects_box';
  static const String screenshotsBox = 'screenshots_box';
  static const String reportsBox = 'reports_box';
  static const String analyticsBox = 'analytics_box';
  static const String activityBox = 'activity_box';
  
  // Settings keys
  static const String themeMode = 'theme_mode';
  static const String locale = 'locale';
  static const String customTheme = 'custom_theme';
  static const String screenshotInterval = 'screenshot_interval';
  static const String idleThreshold = 'idle_threshold';
  static const String trackingEnabled = 'tracking_enabled';
}

class AppConstants {
  // Time tracking
  static const int defaultScreenshotInterval = 10; // minutes
  static const int defaultIdleThreshold = 5; // minutes
  static const int screenshotsPerInterval = 3;
  
  // File paths
  static const String screenshotFolder = 'screenshots';
  static const String reportsFolder = 'reports';
  static const String backupFolder = 'backups';
  
  // Export formats
  static const String pdfFormat = 'pdf';
  static const String excelFormat = 'xlsx';
  static const String csvFormat = 'csv';
  
  // Date formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String timeFormat = 'HH:mm:ss';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
}

class ValidationConstants {
  static const int minProjectNameLength = 2;
  static const int maxProjectNameLength = 50;
  static const int minTaskNameLength = 2;
  static const int maxTaskNameLength = 100;
  static const int minScreenshotInterval = 1;
  static const int maxScreenshotInterval = 60;
  static const int minIdleThreshold = 1;
  static const int maxIdleThreshold = 30;
}
