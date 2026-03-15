import 'package:get_it/get_it.dart';
import 'package:runio/domain/entities/register_body.dart';
import 'package:runio/domain/entities/session_entity.dart';
import 'package:runio/core/errors/register_validation_exception.dart';
import 'package:runio/domain/repositories/auth_repository.dart';
import 'package:runio/domain/storages/session_storage.dart';

class RegisterUseCase {
  final AuthRepository _repository;
  final SessionStorage _storage;

  static const int minPasswordLength = 8;
  static const int minUsernameLength = 3;

  RegisterUseCase({AuthRepository? repository, SessionStorage? storage}):
    _repository = repository ?? GetIt.I.get(),
    _storage = storage ?? GetIt.I.get();

  Future<SessionEntity> call(RegisterBody registerBody) async {
    if (registerBody.password != registerBody.passwordConfirm){
      throw PasswordsNotEqual();
    }
    if (registerBody.username.length < 3) {
      throw ShortUsernameException(
        currentLength: registerBody.username.length,
        requiredLength: minUsernameLength
      );
    }
    if (registerBody.password.length < minPasswordLength) {
      throw ShortPasswordException(
        currentLength: registerBody.password.length,
        requiredLength: minPasswordLength
      );
    }
    if (!RegExp(
      r"^[A-Za-z0-9.!#$%&\'*+/=?^_`{|}~-]+@[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?(?:\.[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?)*$"
    ).hasMatch(registerBody.email)) {
      throw NotValidEmailException();
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(registerBody.password)) {
      throw DoesNotContainSpecialException();
    }
    if (!RegExp(r'(?=.*[a-z])(?=.*[A-Z])').hasMatch(registerBody.password)) {
      throw DoesNotContainBigAndSmallException();
    }
    final session = await _repository.register(registerBody);
    await _storage.saveSession(session);
    return session;
  }
}