import 'package:equatable/equatable.dart';

class TimeEntry extends Equatable {
  final String id;
  final String projectId;
  final DateTime startTime;
  final DateTime? endTime;
  final Duration duration;
  final bool isActive;
  final String? description;
  final Map<String, dynamic> metadata;
  final DateTime createdAt;
  final DateTime updatedAt;

  const TimeEntry({
    required this.id,
    required this.projectId,
    required this.startTime,
    this.endTime,
    required this.duration,
    required this.isActive,
    this.description,
    this.metadata = const {},
    required this.createdAt,
    required this.updatedAt,
  });

  TimeEntry copyWith({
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
    return TimeEntry(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      duration: duration ?? this.duration,
      isActive: isActive ?? this.isActive,
      description: description ?? this.description,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        projectId,
        startTime,
        endTime,
        duration,
        isActive,
        description,
        metadata,
        createdAt,
        updatedAt,
      ];
}
