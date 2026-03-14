import 'package:runio/core/errors/incorrect_login_body_exception.dart';
import 'package:runio/core/errors/not_authorized_exception.dart';
import 'package:runio/core/errors/register_validation_exception.dart';
import 'package:runio/core/errors/server_exception.dart';

class ErrorCastStringHelper {
  static String cast(Object error){
    switch(error){
      case IncorrectLoginBodyException():
        return "Неправильный логин или пароль";
      case NotAuthorizedException():
        return "Вы не авторизированы, войдите в аккаунт";
      case RegisterValidationException():
        switch(error){
          case ShortPasswordException():
            return "Пароль слишком короткий";
          case DoesNotContainSpecialException():
            return "Пароль не содержит специальные символы";
          case DoesNotContainBigAndSmallException():
            return "Пароль не содержит заглавные и строчные буквы";
          case NotValidEmailException():
            return "Почта не валидная";
          case ShortUsernameException():
            return "Никнейм слишком короткий";
          case PasswordsNotEqual():
            return "Пароли не свопадают";
        }
      case ServerException(errorMessages: var messages):
        return messages?.join("\n") ?? "Неизвестная ошибка с сервера";
      case _:
        return "Неизвестная ошибка";
    }
  }
}
