import 'package:auto_route/auto_route.dart';
import 'package:get_it/get_it.dart';
import 'package:runio/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:runio/presentation/router/app_router.dart';

class AuthGuard extends AutoRouteGuard {
  final AuthCubit authCubit = GetIt.I.get();

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final state = authCubit.state;
    if (state is AuthorizedState) {
      resolver.next();
    } else {
      resolver.redirectUntil(LoginRoute());
    }
  }
}