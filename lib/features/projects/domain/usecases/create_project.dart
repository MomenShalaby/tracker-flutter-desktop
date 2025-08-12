import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/project.dart';
import '../repositories/project_repository.dart';

@injectable
class CreateProjectUseCase {
  final ProjectRepository repository;

  CreateProjectUseCase(this.repository);

  Future<Either<Failure, Project>> call(CreateProjectParams params) async {
    // Validate project name
    if (params.name.trim().isEmpty) {
      return const Left(ValidationFailure('Project name cannot be empty'));
    }
    
    if (params.name.trim().length < 2) {
      return const Left(ValidationFailure('Project name must be at least 2 characters long'));
    }
    
    if (params.name.trim().length > 50) {
      return const Left(ValidationFailure('Project name cannot exceed 50 characters'));
    }

    final project = Project(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: params.name.trim(),
      description: params.description.trim(),
      color: params.color,
      isActive: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      clientName: params.clientName?.trim(),
      hourlyRate: params.hourlyRate,
    );

    return repository.createProject(project);
  }
}

class CreateProjectParams {
  final String name;
  final String description;
  final Color color;
  final String? clientName;
  final double? hourlyRate;

  const CreateProjectParams({
    required this.name,
    required this.description,
    required this.color,
    this.clientName,
    this.hourlyRate,
  });
}
