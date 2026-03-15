import 'package:get_it/get_it.dart';
import 'package:hive_ce/hive.dart';
import 'package:runio/data/models/target_hive_model.dart';
import 'package:runio/domain/entities/target_entity.dart';
import 'package:runio/domain/repositories/targets_repository.dart';

class TargetsRepositoryImpl extends TargetsRepository {

  final Box<TargetHiveModel> _box;

  TargetsRepositoryImpl({Box<TargetHiveModel>? box}):
    _box = box ?? GetIt.I.get();

  @override
  Future<void> addTarget(TargetEntity target) async {
    final model = TargetHiveModel.fromEntity(target);
    await _box.add(model);
  }

  @override
  Future<void> deleteTarget(String id) async {
    var (index, model) = _box.values.indexed.singleWhere((r) => r.$2.id == id);
    await _box.deleteAt(index);
  }

  @override
  Future<List<TargetEntity>> fetchTargetsEntity() async {
    final models = _box.values.toList();
    final entities = models.map((e) => e.toEntity()).toList();
    return entities;
  }

  @override
  Future<TargetEntity> getById(String id) async {
    var model = _box.values.singleWhere((e) => e.id == id);
    return model.toEntity();
  }

  @override
  Future<void> updateTarget(TargetEntity target) async {
    var (index, _) = _box.values.indexed.singleWhere((r) => r.$2.id == target.id);
    final newModel = TargetHiveModel.fromEntity(target);
    _box.putAt(index, newModel);
  }
}