import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class Project extends Equatable {
  final String id;
  final String name;
  final String description;
  final Color color;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Duration totalTime;
  final String? clientName;
  final double? hourlyRate;
  final Map<String, dynamic> metadata;

  const Project({
    required this.id,
    required this.name,
    required this.description,
    required this.color,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.totalTime = Duration.zero,
    this.clientName,
    this.hourlyRate,
    this.metadata = const {},
  });

  Project copyWith({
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
    return Project(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      color: color ?? this.color,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      totalTime: totalTime ?? this.totalTime,
      clientName: clientName ?? this.clientName,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      metadata: metadata ?? this.metadata,
    );
  }

  double get estimatedEarnings {
    if (hourlyRate == null) return 0.0;
    return (totalTime.inMinutes / 60.0) * hourlyRate!;
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        color,
        isActive,
        createdAt,
        updatedAt,
        totalTime,
        clientName,
        hourlyRate,
        metadata,
      ];
}
