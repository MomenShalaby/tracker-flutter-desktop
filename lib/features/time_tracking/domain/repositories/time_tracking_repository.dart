import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/time_entry.dart';

abstract class TimeTrackingRepository {
  Future<Either<Failure, List<TimeEntry>>> getAllTimeEntries();
  Future<Either<Failure, List<TimeEntry>>> getTimeEntriesByProject(String projectId);
  Future<Either<Failure, List<TimeEntry>>> getTimeEntriesByDateRange(
    DateTime startDate, 
    DateTime endDate,
  );
  Future<Either<Failure, TimeEntry?>> getActiveTimeEntry();
  Future<Either<Failure, TimeEntry>> createTimeEntry(TimeEntry timeEntry);
  Future<Either<Failure, TimeEntry>> updateTimeEntry(TimeEntry timeEntry);
  Future<Either<Failure, void>> deleteTimeEntry(String id);
  Future<Either<Failure, TimeEntry>> startTracking(String projectId, {String? description});
  Future<Either<Failure, TimeEntry>> stopTracking();
  Future<Either<Failure, TimeEntry>> pauseTracking();
  Future<Either<Failure, TimeEntry>> resumeTracking();
  Stream<TimeEntry?> watchActiveTimeEntry();
  Future<Either<Failure, Duration>> getTotalTimeByProject(String projectId);
  Future<Either<Failure, Duration>> getTotalTimeByDateRange(
    DateTime startDate, 
    DateTime endDate,
  );
}
