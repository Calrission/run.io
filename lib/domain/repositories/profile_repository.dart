import 'package:runio/domain/entities/user_entity.dart';

abstract class ProfileRepository {
  Future<UserEntity> getMe();
}