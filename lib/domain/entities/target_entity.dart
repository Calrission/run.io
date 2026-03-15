import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:runio/domain/enum/target_time_type.dart';
import 'package:runio/domain/enum/target_type.dart';

part 'target_entity.g.dart';
part 'target_entity.freezed.dart';

@Freezed()
abstract class TargetEntity with _$TargetEntity {
  const factory TargetEntity({
    required String id,
    required TargetType type,
    required TargetTimeType timeType,
    required double value
  }) = _TargetEntity;

  factory TargetEntity.fromJson(Map<String, dynamic> json) =>
      _$TargetEntityFromJson(json);

  factory TargetEntity.newEntity({
    required TargetType type,
    required TargetTimeType timeType,
    required double value
  }) => _TargetEntity(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    type: type,
    timeType: timeType,
    value: value
  );
}