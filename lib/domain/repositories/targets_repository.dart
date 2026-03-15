import 'package:runio/domain/entities/target_entity.dart';

abstract class TargetsRepository {
  Future<List<TargetEntity>> fetchTargetsEntity();
  Future<TargetEntity> getById(String id);
  Future<void> addTarget(TargetEntity target);
  Future<void> updateTarget(TargetEntity target);
  Future<void> deleteTarget(String id);
}