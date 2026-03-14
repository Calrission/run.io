import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:runio/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:runio/presentation/router/app_router.dart';

@RoutePage()
class InitialPage extends StatelessWidget {
  InitialPage({super.key});

  final _authCubit = GetIt.I.get<AuthCubit>();

  @override
  Widget build(BuildContext context) {
    _authCubit.loginSavedSession();
    return BlocListener<AuthCubit, AuthState>(
      bloc: _authCubit,
      listener: (context, state) {
        switch(state){
          case ErrorNotAuthorizedState():
          case NotAuthorizedState():
          case AuthorizedState():
            context.router.replace(HomeRoute());
          case LoadingAuthState():
            return;
        }
      },
      child: Center(child: CircularProgressIndicator()),
    );
  }
}