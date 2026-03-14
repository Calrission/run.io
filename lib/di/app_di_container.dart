import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:runio/data/interceptors/authorization_interceptor.dart';
import 'package:runio/data/repositories/auth_repository.dart';
import 'package:runio/data/repositories/profile_repository.dart';
import 'package:runio/data/repositories/stats_repository.dart';
import 'package:runio/data/storages/session_storage.dart';
import 'package:runio/di/di_container.dart';
import 'package:runio/domain/repositories/auth_repository.dart';
import 'package:runio/domain/repositories/profile_repository.dart';
import 'package:runio/domain/repositories/stats_repository.dart';
import 'package:runio/domain/storages/session_storage.dart';
import 'package:runio/domain/usecases/get_auth_session.dart';
import 'package:runio/domain/usecases/get_leaderboard_use_case.dart';
import 'package:runio/domain/usecases/get_stats_use_case.dart';
import 'package:runio/domain/usecases/get_user_use_case.dart';
import 'package:runio/domain/usecases/login_use_case.dart';
import 'package:runio/domain/usecases/logout_use_case.dart';
import 'package:runio/domain/usecases/register_use_case.dart';
import 'package:runio/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:runio/presentation/bloc/profile_cubit/profile_cubit.dart';

class AppDiContainer extends DiContainer {

  @override
  void injectUseCase() {
    GetIt.I.registerSingleton(LoginUseCase());
    GetIt.I.registerSingleton(RegisterUseCase());
    GetIt.I.registerSingleton(LogoutUseCase());
    GetIt.I.registerSingleton(GetLeaderboardUseCase());
    GetIt.I.registerSingleton(GetStatsUseCase());
    GetIt.I.registerSingleton(GetAuthSessionUseCase());
    GetIt.I.registerSingleton(GetUserUseCase());
  }

  @override
  void injectStorage() {
    GetIt.I.registerSingleton(FlutterSecureStorage());
    GetIt.I.registerSingleton<SessionStorage>(SessionStorageImpl());
  }

  @override
  void injectRepository() {
    final dio = Dio(BaseOptions(
      baseUrl: "https://dev.api.terrun.ru/api/v1/",
    ))..interceptors.addAll([
      AuthorizationInterceptor()
    ]);
    GetIt.I.registerSingleton(dio);

    GetIt.I.registerSingleton<AuthRepository>(AuthRepositoryImpl());
    GetIt.I.registerSingleton<ProfileRepository>(ProfileRepositoryImpl());
    GetIt.I.registerSingleton<StatsRepository>(StatsRepositoryImpl());
  }

  @override
  void injectBloc() {
    GetIt.I.registerSingleton<AuthCubit>(AuthCubit());
    GetIt.I.registerSingleton<ProfileCubit>(ProfileCubit());
  }
}