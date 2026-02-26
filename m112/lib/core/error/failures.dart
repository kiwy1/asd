import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const factory Failure.server({
    required String message,
    int? statusCode,
  }) = ServerFailure;

  const factory Failure.network({
    required String message,
  }) = NetworkFailure;

  const factory Failure.storage({
    required String message,
  }) = StorageFailure;

  const factory Failure.permission({
    required String message,
  }) = PermissionFailure;

  const factory Failure.cancelled() = CancelledFailure;

  const factory Failure.unknown({
    required String message,
  }) = UnknownFailure;
}
