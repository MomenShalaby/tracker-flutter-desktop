import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/time_entry.dart';

part 'time_entry_model.g.dart';

@HiveType(typeId: 0)
@JsonSerializable()
class TimeEntryModel extends TimeEntry {
  @HiveField(0)
  @override
  final String id;

  @HiveField(1)
  @override
  final String projectId;

  @HiveField(2)
  @override
  final DateTime startTime;

  @HiveField(3)
  @override
  final DateTime? endTime;

  @HiveField(4)
  final int durationInMilliseconds;

  @HiveField(5)
  @override
  final bool isActive;

  @HiveField(6)
  @override
  final String? description;

  @HiveField(7)
  @override
  final Map<String, dynamic> metadata;

  @HiveField(8)
  @override
  final DateTime createdAt;

  @HiveField(9)
  @override
  final DateTime updatedAt;

  const TimeEntryModel({
    required this.id,
    required this.projectId,
    required this.startTime,
    this.endTime,
    required this.durationInMilliseconds,
    required this.isActive,
    this.description,
    this.metadata = const {},
    required this.createdAt,
    required this.updatedAt,
  }) : super(
          id: id,
          projectId: projectId,
          startTime: startTime,
          endTime: endTime,
          duration: Duration(milliseconds: durationInMilliseconds),
          isActive: isActive,
          description: description,
          metadata: metadata,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory TimeEntryModel.fromEntity(TimeEntry entity) {
    return TimeEntryModel(
      id: entity.id,
      projectId: entity.projectId,
      startTime: entity.startTime,
      endTime: entity.endTime,
      durationInMilliseconds: entity.duration.inMilliseconds,
      isActive: entity.isActive,
      description: entity.description,
      metadata: entity.metadata,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  TimeEntry toEntity() {
    return TimeEntry(
      id: id,
      projectId: projectId,
      startTime: startTime,
      endTime: endTime,
      duration: Duration(milliseconds: durationInMilliseconds),
      isActive: isActive,
      description: description,
      metadata: metadata,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory TimeEntryModel.fromJson(Map<String, dynamic> json) =>
      _$TimeEntryModelFromJson(json);

  Map<String, dynamic> toJson() => _$TimeEntryModelToJson(this);

  @override
  TimeEntryModel copyWith({
    String? id,
    String? projectId,
    DateTime? startTime,
    DateTime? endTime,
    Duration? duration,
    bool? isActive,
    String? description,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TimeEntryModel(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      durationInMilliseconds: duration?.inMilliseconds ?? durationInMilliseconds,
      isActive: isActive ?? this.isActive,
      description: description ?? this.description,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
