import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:runio/data/utils/cast_zone.dart';
import 'package:runio/domain/entities/user_entity.dart';
import 'package:runio/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl extends ProfileRepository {

  final Dio _dio;

  ProfileRepositoryImpl({Dio? dio}): _dio = dio ?? GetIt.I.get();

  @override
  Future<UserEntity> getMe() {
    return dioExceptionZone(() async {
      final response = await _dio.get("auth/me", options: Options(
        headers: {
          "Authorization": ""
        }
      ));
      return UserEntity.fromJson(response.data);
    });
  }
}