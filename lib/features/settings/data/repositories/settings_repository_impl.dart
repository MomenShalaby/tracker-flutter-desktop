import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_local_data_source.dart';
import '../models/app_settings_model.dart';

@Injectable(as: SettingsRepository)
class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDataSource _localDataSource;

  SettingsRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, AppSettings>> getSettings() async {
    try {
      final settingsModel = await _localDataSource.getSettings();
      
      if (settingsModel == null) {
        // Return default settings if none exist
        const defaultSettings = AppSettings();
        await _localDataSource.saveSettings(
          AppSettingsModel.fromEntity(defaultSettings),
        );
        return const Right(defaultSettings);
      }
      
      return Right(settingsModel.toEntity());
    } catch (e) {
      return Left(StorageFailure('Failed to load settings: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> saveSettings(AppSettings settings) async {
    try {
      final settingsModel = AppSettingsModel.fromEntity(settings);
      await _localDataSource.saveSettings(settingsModel);
      return const Right(null);
    } catch (e) {
      return Left(StorageFailure('Failed to save settings: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> resetSettings() async {
    try {
      await _localDataSource.clearSettings();
      return const Right(null);
    } catch (e) {
      return Left(StorageFailure('Failed to reset settings: $e'));
    }
  }

  @override
  Stream<AppSettings> watchSettings() async* {
    // For now, we'll implement a simple stream
    // In a more advanced implementation, you might use Hive's watch features
    try {
      final result = await getSettings();
      yield result.fold(
        (failure) => const AppSettings(),
        (settings) => settings,
      );
    } catch (e) {
      yield const AppSettings();
    }
  }

  @override
  Future<Either<Failure, void>> exportSettings(String filePath) async {
    try {
      final result = await getSettings();
      
      return result.fold(
        (failure) => Left(failure),
        (settings) async {
          try {
            final settingsModel = AppSettingsModel.fromEntity(settings);
            final jsonString = jsonEncode(settingsModel.toJson());
            
            final file = File(filePath);
            await file.writeAsString(jsonString);
            
            return const Right(null);
          } catch (e) {
            return Left(FileSystemFailure('Failed to export settings: $e'));
          }
        },
      );
    } catch (e) {
      return Left(ExportFailure('Failed to export settings: $e'));
    }
  }

  @override
  Future<Either<Failure, AppSettings>> importSettings(String filePath) async {
    try {
      final file = File(filePath);
      
      if (!await file.exists()) {
        return const Left(FileSystemFailure('Settings file does not exist'));
      }
      
      final jsonString = await file.readAsString();
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      
      final settingsModel = AppSettingsModel.fromJson(jsonMap);
      await _localDataSource.saveSettings(settingsModel);
      
      return Right(settingsModel.toEntity());
    } catch (e) {
      return Left(FileSystemFailure('Failed to import settings: $e'));
    }
  }
}
