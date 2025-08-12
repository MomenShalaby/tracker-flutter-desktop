import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/project.dart';

part 'project_model.g.dart';

@HiveType(typeId: 1)
@JsonSerializable()
class ProjectModel extends Project {
  @HiveField(0)
  @override
  final String id;

  @HiveField(1)
  @override
  final String name;

  @HiveField(2)
  @override
  final String description;

  @HiveField(3)
  final int colorValue;

  @HiveField(4)
  @override
  final bool isActive;

  @HiveField(5)
  @override
  final DateTime createdAt;

  @HiveField(6)
  @override
  final DateTime updatedAt;

  @HiveField(7)
  final int totalTimeInMilliseconds;

  @HiveField(8)
  @override
  final String? clientName;

  @HiveField(9)
  @override
  final double? hourlyRate;

  @HiveField(10)
  @override
  final Map<String, dynamic> metadata;

  const ProjectModel({
    required this.id,
    required this.name,
    required this.description,
    required this.colorValue,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.totalTimeInMilliseconds = 0,
    this.clientName,
    this.hourlyRate,
    this.metadata = const {},
  }) : super(
          id: id,
          name: name,
          description: description,
          color: Color(colorValue),
          isActive: isActive,
          createdAt: createdAt,
          updatedAt: updatedAt,
          totalTime: Duration(milliseconds: totalTimeInMilliseconds),
          clientName: clientName,
          hourlyRate: hourlyRate,
          metadata: metadata,
        );

  factory ProjectModel.fromEntity(Project entity) {
    return ProjectModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      colorValue: entity.color.value,
      isActive: entity.isActive,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      totalTimeInMilliseconds: entity.totalTime.inMilliseconds,
      clientName: entity.clientName,
      hourlyRate: entity.hourlyRate,
      metadata: entity.metadata,
    );
  }

  Project toEntity() {
    return Project(
      id: id,
      name: name,
      description: description,
      color: Color(colorValue),
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
      totalTime: Duration(milliseconds: totalTimeInMilliseconds),
      clientName: clientName,
      hourlyRate: hourlyRate,
      metadata: metadata,
    );
  }

  factory ProjectModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectModelToJson(this);

  @override
  ProjectModel copyWith({
    String? id,
    String? name,
    String? description,
    Color? color,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    Duration? totalTime,
    String? clientName,
    double? hourlyRate,
    Map<String, dynamic>? metadata,
  }) {
    return ProjectModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      colorValue: color?.value ?? colorValue,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      totalTimeInMilliseconds: totalTime?.inMilliseconds ?? totalTimeInMilliseconds,
      clientName: clientName ?? this.clientName,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      metadata: metadata ?? this.metadata,
    );
  }
}
