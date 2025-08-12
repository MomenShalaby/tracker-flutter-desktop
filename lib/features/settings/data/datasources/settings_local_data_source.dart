import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/storage_keys.dart';
import '../models/app_settings_model.dart';

abstract class SettingsLocalDataSource {
  Future<AppSettingsModel?> getSettings();
  Future<void> saveSettings(AppSettingsModel settings);
  Future<void> clearSettings();
}

@Injectable(as: SettingsLocalDataSource)
class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  final Box<dynamic> _box;

  SettingsLocalDataSourceImpl() : _box = Hive.box(StorageKeys.settingsBox);

  @override
  Future<AppSettingsModel?> getSettings() async {
    try {
      final data = _box.get('app_settings');
      if (data == null) return null;
      
      if (data is AppSettingsModel) {
        return data;
      } else if (data is Map<String, dynamic>) {
        return AppSettingsModel.fromJson(Map<String, dynamic>.from(data));
      }
      
      return null;
    } catch (e) {
      throw Exception('Failed to load settings: $e');
    }
  }

  @override
  Future<void> saveSettings(AppSettingsModel settings) async {
    try {
      await _box.put('app_settings', settings);
    } catch (e) {
      throw Exception('Failed to save settings: $e');
    }
  }

  @override
  Future<void> clearSettings() async {
    try {
      await _box.delete('app_settings');
    } catch (e) {
      throw Exception('Failed to clear settings: $e');
    }
  }
}
