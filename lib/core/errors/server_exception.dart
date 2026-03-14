import 'package:equatable/equatable.dart';

class ServerException with EquatableMixin {
  final Object originException;
  final List<String>? errorMessages;

  factory ServerException.fromMessage({
    required Object originException,
    required String message,
  }) {
    return ServerException(
      originException: originException,
      errorMessages: [message],
    );
  }

  factory ServerException.unknown({
    required Object originException,
  }) {
    return ServerException(
      originException: originException,
      errorMessages: ["An unknown server error occurred."],
    );
  }

  ServerException({required this.originException, this.errorMessages});

  @override
  List<Object?> get props => [originException, errorMessages];
}