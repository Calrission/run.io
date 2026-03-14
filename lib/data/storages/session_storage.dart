import 'dart:convert';

import 'package:get_it/get_it.dart';
import 'package:runio/domain/entities/session_entity.dart';
import 'package:runio/domain/storages/session_storage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SessionStorageImpl implements SessionStorage {

  final FlutterSecureStorage _secureStorage;

  SessionStorageImpl({FlutterSecureStorage? secureStorage}):
      _secureStorage = secureStorage ?? GetIt.I.get();

  static const _key = "session_key";

  @override
  Future<void> clearSession() {
    return _secureStorage.deleteAll();
  }

  @override
  Future<SessionEntity?> getSession() async {
    final jsonString = await _secureStorage.read(key: _key);
    if (jsonString == null) {
      return null;
    }
    final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
    return SessionEntity.fromJson(jsonMap);
  }

  @override
  Future<void> saveSession(SessionEntity session) {
    final jsonMap = session.toJson();
    final jsonString = jsonEncode(jsonMap);
    return _secureStorage.write(key: _key, value: jsonString);
  }
}