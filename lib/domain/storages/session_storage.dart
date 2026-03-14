import 'package:runio/domain/entities/session_entity.dart';

abstract class SessionStorage {
  Future<void> saveSession(SessionEntity session);
  Future<SessionEntity?> getSession();
  Future<void> clearSession();
}