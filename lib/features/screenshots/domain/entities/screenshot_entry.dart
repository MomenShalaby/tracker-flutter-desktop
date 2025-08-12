import 'package:equatable/equatable.dart';

class ScreenshotEntry extends Equatable {
  final String id;
  final String timeEntryId;
  final String filePath;
  final DateTime timestamp;
  final int width;
  final int height;
  final double quality;
  final bool isDeleted;
  final Map<String, dynamic> metadata;

  const ScreenshotEntry({
    required this.id,
    required this.timeEntryId,
    required this.filePath,
    required this.timestamp,
    required this.width,
    required this.height,
    required this.quality,
    this.isDeleted = false,
    this.metadata = const {},
  });

  ScreenshotEntry copyWith({
    String? id,
    String? timeEntryId,
    String? filePath,
    DateTime? timestamp,
    int? width,
    int? height,
    double? quality,
    bool? isDeleted,
    Map<String, dynamic>? metadata,
  }) {
    return ScreenshotEntry(
      id: id ?? this.id,
      timeEntryId: timeEntryId ?? this.timeEntryId,
      filePath: filePath ?? this.filePath,
      timestamp: timestamp ?? this.timestamp,
      width: width ?? this.width,
      height: height ?? this.height,
      quality: quality ?? this.quality,
      isDeleted: isDeleted ?? this.isDeleted,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  List<Object?> get props => [
        id,
        timeEntryId,
        filePath,
        timestamp,
        width,
        height,
        quality,
        isDeleted,
        metadata,
      ];
}
