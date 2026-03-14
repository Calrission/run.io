import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:runio/presentation/pages/home/home_page.dart';
import 'package:runio/presentation/pages/initial/initial_page.dart';
import 'package:runio/presentation/pages/login/login_page.dart';
import 'package:runio/presentation/pages/sign_up/sign_up_page.dart';
import 'package:runio/presentation/router/guards/auth_guard.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: "Screen|Page,Route")
class AppRouter extends RootStackRouter {

  @override
  RouteType get defaultRouteType => RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
    CustomRoute(
      page: LoginRoute.page,
      path: "/auth/login",
      transitionsBuilder: TransitionsBuilders.fadeIn
    ),
    CustomRoute(
      page: SignUpRoute.page,
      path: "/auth/register",
      transitionsBuilder: TransitionsBuilders.fadeIn
    ),
    CustomRoute(
      page: HomeRoute.page,
      path: "/home",
      guards: [AuthGuard()],
      transitionsBuilder: TransitionsBuilders.fadeIn
    ),
    CustomRoute(
      page: InitialRoute.page,
      path: "/",
      initial: true,
      transitionsBuilder: TransitionsBuilders.fadeIn
    )
  ];
}