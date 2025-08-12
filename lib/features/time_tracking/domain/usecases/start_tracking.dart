import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/time_entry.dart';
import '../repositories/time_tracking_repository.dart';

@injectable
class StartTrackingUseCase {
  final TimeTrackingRepository repository;

  StartTrackingUseCase(this.repository);

  Future<Either<Failure, TimeEntry>> call(StartTrackingParams params) async {
    // Check if there's already an active session
    final activeResult = await repository.getActiveTimeEntry();
    
    return activeResult.fold(
      (failure) => Left(failure),
      (activeEntry) {
        if (activeEntry != null) {
          return const Left(ValidationFailure('There is already an active tracking session'));
        }
        
        return repository.startTracking(
          params.projectId,
          description: params.description,
        );
      },
    );
  }
}

class StartTrackingParams {
  final String projectId;
  final String? description;

  const StartTrackingParams({
    required this.projectId,
    this.description,
  });
}
