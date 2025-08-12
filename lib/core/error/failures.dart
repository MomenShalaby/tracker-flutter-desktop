import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure();
  
  @override
  List<Object> get props => [];
}

class StorageFailure extends Failure {
  final String message;
  
  const StorageFailure(this.message);
  
  @override
  List<Object> get props => [message];
}

class NetworkFailure extends Failure {
  final String message;
  
  const NetworkFailure(this.message);
  
  @override
  List<Object> get props => [message];
}

class ValidationFailure extends Failure {
  final String message;
  
  const ValidationFailure(this.message);
  
  @override
  List<Object> get props => [message];
}

class PermissionFailure extends Failure {
  final String message;
  
  const PermissionFailure(this.message);
  
  @override
  List<Object> get props => [message];
}

class FileSystemFailure extends Failure {
  final String message;
  
  const FileSystemFailure(this.message);
  
  @override
  List<Object> get props => [message];
}

class ScreenshotFailure extends Failure {
  final String message;
  
  const ScreenshotFailure(this.message);
  
  @override
  List<Object> get props => [message];
}

class ExportFailure extends Failure {
  final String message;
  
  const ExportFailure(this.message);
  
  @override
  List<Object> get props => [message];
}
