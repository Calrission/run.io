import 'package:get_it/get_it.dart';
import 'package:runio/domain/entities/user_entity.dart';
import 'package:runio/domain/repositories/profile_repository.dart';

class GetUserUseCase {

  final ProfileRepository _profileRepository;

  GetUserUseCase({ProfileRepository? profileRepository}):
    _profileRepository = profileRepository ?? GetIt.I.get();

  Future<UserEntity> call() async {
    final profile = await _profileRepository.getMe();
    return profile;
  }
}