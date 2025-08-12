import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import '../constants/storage_keys.dart';
import 'service_locator.config.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> initializeDependencies() async {
  // Initialize Hive boxes
  await _initializeHiveBoxes();
  
  // Initialize dependency injection
  getIt.init();
}

Future<void> _initializeHiveBoxes() async {
  // Register Hive adapters here if needed
  
  // Open all required boxes
  await Hive.openBox(StorageKeys.settingsBox);
  await Hive.openBox(StorageKeys.timeTrackingBox);
  await Hive.openBox(StorageKeys.projectsBox);
  await Hive.openBox(StorageKeys.screenshotsBox);
  await Hive.openBox(StorageKeys.reportsBox);
  await Hive.openBox(StorageKeys.analyticsBox);
  await Hive.openBox(StorageKeys.activityBox);
}
