import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:runio/core/bloc/with_data.dart';
import 'package:runio/core/bloc/with_error.dart';
import 'package:runio/core/bloc/with_loading.dart';
import 'package:runio/domain/entities/login_body.dart';
import 'package:runio/domain/entities/register_body.dart';
import 'package:runio/domain/entities/session_entity.dart';
import 'package:runio/domain/usecases/auth/get_auth_session.dart';
import 'package:runio/domain/usecases/auth/login_use_case.dart';
import 'package:runio/domain/usecases/auth/logout_use_case.dart';
import 'package:runio/domain/usecases/auth/register_use_case.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {

  final LoginUseCase _loginUseCase = GetIt.I.get();
  final GetAuthSessionUseCase _getAuthSessionUseCase = GetIt.I.get();
  final LogoutUseCase _logoutUseCase = GetIt.I.get();
  final RegisterUseCase _registerUseCase = GetIt.I.get();

  AuthCubit() : super(NotAuthorizedState());

  void login(LoginBody body) async {
    if (state is AuthorizedState){
      return;
    }
    try {
      emit(LoadingAuthState());
      final session = await _loginUseCase.call(body);
      emit(AuthorizedState(data: session));
    } on Object catch(e) {
      emit(ErrorNotAuthorizedState(error: e));
    }
  }

  void register(RegisterBody body) async {
    if (state is AuthorizedState){
      return;
    }
    try {
      emit(LoadingAuthState());
      final session = await _registerUseCase.call(body);
      emit(AuthorizedState(data: session));
    } on Object catch(e){
      emit(ErrorNotAuthorizedState(error: e));
    }
  }

  void logout() async {
    if (state is! AuthorizedState){
      return;
    }
    try {
      await _logoutUseCase();
      emit(NotAuthorizedState());
    } on Object catch(e){
      emit(ErrorNotAuthorizedState(error: e));
    }
  }

  void loginSavedSession() async {
    if (state is AuthorizedState){
      return;
    }
    try {
      emit(LoadingAuthState());
      final session = await _getAuthSessionUseCase();
      if (session == null){
        emit(NotAuthorizedState());
      } else {
        emit(AuthorizedState(data: session));
      }
    } on Object catch(e){
      emit(ErrorNotAuthorizedState(error: e));
    }
  }
}
