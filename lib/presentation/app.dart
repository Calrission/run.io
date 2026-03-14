import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:runio/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:runio/presentation/router/app_router.dart';
import 'package:runio/presentation/theme/app_theme_extension.dart';
import 'package:runio/presentation/theme/palette.dart';
import 'package:runio/presentation/theme/text_styles.dart';

class MyApp extends StatelessWidget {

  MyApp({super.key});

  final _router = AppRouter();

  @override
  Widget build(BuildContext context) {
    final appThemeExtension = AppThemeExtension(palette: Palette.dark());
    final palette = appThemeExtension.palette;
    return MaterialApp.router(
      title: 'RUN.IO',
      routerConfig: _router.config(),
      builder: (context, child) {
        return BlocListener<AuthCubit, AuthState>(
          bloc: GetIt.I.get(),
          listenWhen: (previous, current) => current is! LoadingAuthState,
          listener: (context, state) {
            if (state is ErrorNotAuthorizedState && [LoginRoute.name, SignUpRoute.name].contains(_router.current.name)){
              return;
            }
            _router.replace(const HomeRoute());
          },
          child: child,
        );
      },
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: palette.accent
        ).copyWith(brightness: palette.brightness),
        extensions: [appThemeExtension],
        iconTheme: IconThemeData(
          color: palette.text
        ),
        brightness: palette.brightness,
        primaryColor: palette.accent,
        scaffoldBackgroundColor: palette.background,
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: palette.text,
          selectionColor: palette.accent.withAlpha(48),
          selectionHandleColor: palette.accent,
        ),
        progressIndicatorTheme: ProgressIndicatorThemeData(
          color: palette.accent,
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: Size.fromHeight(48),
            foregroundColor: palette.accent,
            textStyle: TS.button,
            side: BorderSide(
              color: palette.accent,
              width: 2
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          )
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: Size.fromHeight(45),
            backgroundColor: palette.accent,
            foregroundColor: palette.textOnAccent,
            padding: EdgeInsets.symmetric(vertical: 15),
            textStyle: TS.button,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        )
      ),
    );
  }
}