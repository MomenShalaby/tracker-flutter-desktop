import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/time_entry.dart';
import '../repositories/time_tracking_repository.dart';

@injectable
class StopTrackingUseCase {
  final TimeTrackingRepository repository;

  StopTrackingUseCase(this.repository);

  Future<Either<Failure, TimeEntry>> call() async {
    // Check if there's an active session
    final activeResult = await repository.getActiveTimeEntry();
    
    return activeResult.fold(
      (failure) => Left(failure),
      (activeEntry) {
        if (activeEntry == null) {
          return const Left(ValidationFailure('No active tracking session found'));
        }
        
        return repository.stopTracking();
      },
    );
  }
}
