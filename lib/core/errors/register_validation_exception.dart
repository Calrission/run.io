sealed class RegisterValidationException {}

class ShortPasswordException extends RegisterValidationException {
  final int currentLength;
  final int requiredLength;

  ShortPasswordException({required this.currentLength, required this.requiredLength});
}

class DoesNotContainSpecialException extends RegisterValidationException {}
class DoesNotContainBigAndSmallException extends RegisterValidationException {}
class NotValidEmailException extends RegisterValidationException {}

class ShortUsernameException extends RegisterValidationException {
  final int currentLength;
  final int requiredLength;

  ShortUsernameException({required this.currentLength, required this.requiredLength});
}

class PasswordsNotEqual extends RegisterValidationException {}