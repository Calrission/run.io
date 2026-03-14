import 'package:dio/dio.dart';
import 'package:runio/core/errors/not_authorized_exception.dart';
import 'package:runio/core/errors/server_exception.dart';

Future<T> dioExceptionZone<T>(Future<T> Function() fn) async {
  try {
    final result = await fn();
    return result;
  } on DioException catch(e) {
    final objJson = e.response?.data;
    if (objJson is Map<String, dynamic>) {
      if (objJson.containsKey('detail')){
        final detail = objJson['detail'];
        if (detail is String) {
          throw ServerException.fromMessage(originException: e, message: detail);
        }
      } else if (objJson.containsKey("error")){
        final error = objJson['error'];
        if (error is String) {
          throw ServerException.fromMessage(originException: e, message: error);
        }
      } else if (objJson.values.every((e) => e is List && e.every((t) => t is String))) {
        final errors = <String>[];
        for (final value in objJson.values) {
          final list = value as List;
          for (final item in list) {
            if (item is String) {
              errors.add(item);
            }
          }
        }
        throw ServerException(originException: e, errorMessages: errors);
      }
    }
    if (e.response?.statusCode == 401) {
      throw NotAuthorizedException();
    }
    throw ServerException.unknown(originException: e);
  }
}