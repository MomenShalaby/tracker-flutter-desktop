import 'package:equatable/equatable.dart';

enum ActivityType {
  mouseClick,
  keyboardInput,
  mouseMovement,
  applicationSwitch,
  windowFocus,
  idle,
}

class ActivityEntry extends Equatable {
  final String id;
  final String timeEntryId;
  final ActivityType type;
  final DateTime timestamp;
  final Map<String, dynamic> data;
  final Duration duration;

  const ActivityEntry({
    required this.id,
    required this.timeEntryId,
    required this.type,
    required this.timestamp,
    required this.data,
    this.duration = Duration.zero,
  });

  ActivityEntry copyWith({
    String? id,
    String? timeEntryId,
    ActivityType? type,
    DateTime? timestamp,
    Map<String, dynamic>? data,
    Duration? duration,
  }) {
    return ActivityEntry(
      id: id ?? this.id,
      timeEntryId: timeEntryId ?? this.timeEntryId,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
      data: data ?? this.data,
      duration: duration ?? this.duration,
    );
  }

  @override
  List<Object?> get props => [
        id,
        timeEntryId,
        type,
        timestamp,
        data,
        duration,
      ];
}

class MouseClickData {
  final double x;
  final double y;
  final String button; // left, right, middle
  final int clickCount;

  const MouseClickData({
    required this.x,
    required this.y,
    required this.button,
    this.clickCount = 1,
  });

  Map<String, dynamic> toJson() {
    return {
      'x': x,
      'y': y,
      'button': button,
      'clickCount': clickCount,
    };
  }

  factory MouseClickData.fromJson(Map<String, dynamic> json) {
    return MouseClickData(
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      button: json['button'] as String,
      clickCount: json['clickCount'] as int? ?? 1,
    );
  }
}

class MouseMovementData {
  final double startX;
  final double startY;
  final double endX;
  final double endY;
  final double distance;

  const MouseMovementData({
    required this.startX,
    required this.startY,
    required this.endX,
    required this.endY,
    required this.distance,
  });

  Map<String, dynamic> toJson() {
    return {
      'startX': startX,
      'startY': startY,
      'endX': endX,
      'endY': endY,
      'distance': distance,
    };
  }

  factory MouseMovementData.fromJson(Map<String, dynamic> json) {
    return MouseMovementData(
      startX: (json['startX'] as num).toDouble(),
      startY: (json['startY'] as num).toDouble(),
      endX: (json['endX'] as num).toDouble(),
      endY: (json['endY'] as num).toDouble(),
      distance: (json['distance'] as num).toDouble(),
    );
  }
}

class ApplicationSwitchData {
  final String fromApplication;
  final String toApplication;
  final String windowTitle;

  const ApplicationSwitchData({
    required this.fromApplication,
    required this.toApplication,
    required this.windowTitle,
  });

  Map<String, dynamic> toJson() {
    return {
      'fromApplication': fromApplication,
      'toApplication': toApplication,
      'windowTitle': windowTitle,
    };
  }

  factory ApplicationSwitchData.fromJson(Map<String, dynamic> json) {
    return ApplicationSwitchData(
      fromApplication: json['fromApplication'] as String,
      toApplication: json['toApplication'] as String,
      windowTitle: json['windowTitle'] as String,
    );
  }
}
