import 'package:freezed_annotation/freezed_annotation.dart';

part 'stats_entity.g.dart';
part 'stats_entity.freezed.dart';

@Freezed()
abstract class StatsEntity with _$StatsEntity {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory StatsEntity({
    required String id,
    required String username,
    required String email,
    required String totalDuration,
    required int totalDistance,
    required int totalArea,
    required String totalRuns,
    required String validRuns,
    required String invalidRuns,
    required String averageSpeed,
  }) = _StatsEntity;

  factory StatsEntity.fromJson(Map<String, dynamic> json) =>
      _$StatsEntityFromJson(json);
}