import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/project.dart';

abstract class ProjectRepository {
  Future<Either<Failure, List<Project>>> getAllProjects();
  Future<Either<Failure, List<Project>>> getActiveProjects();
  Future<Either<Failure, Project?>> getProjectById(String id);
  Future<Either<Failure, Project>> createProject(Project project);
  Future<Either<Failure, Project>> updateProject(Project project);
  Future<Either<Failure, void>> deleteProject(String id);
  Future<Either<Failure, void>> archiveProject(String id);
  Future<Either<Failure, void>> restoreProject(String id);
  Stream<List<Project>> watchProjects();
  Future<Either<Failure, List<Project>>> searchProjects(String query);
  Future<Either<Failure, void>> updateProjectTotalTime(String projectId, Duration totalTime);
}
