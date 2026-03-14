part of 'auth_cubit.dart';

sealed class AuthState {}

final class NotAuthorizedState extends AuthState {}

final class LoadingAuthState extends WithLoading implements AuthState {}

final class ErrorNotAuthorizedState extends WithError implements AuthState  {
  ErrorNotAuthorizedState({required super.error});
}

final class AuthorizedState extends WithDataState<SessionEntity> implements AuthState {
  AuthorizedState({required super.data});
}
