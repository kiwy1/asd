import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const factory Failure.cache({String? message}) = CacheFailure;
  const factory Failure.unexpected({String? message}) = UnexpectedFailure;
}
