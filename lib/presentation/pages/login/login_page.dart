import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:runio/core/extensions/sized_box_extension.dart';
import 'package:runio/core/widgets/error_dialog.dart';
import 'package:runio/domain/entities/login_body.dart';
import 'package:runio/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:runio/presentation/router/app_router.dart';
import 'package:runio/presentation/theme/app_theme_extension.dart';
import 'package:runio/presentation/theme/text_styles.dart';
import 'package:runio/presentation/widgets/input_field.dart';

@RoutePage()
class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final _email = TextEditingController();
  final _password = TextEditingController();

  final _authCubit = GetIt.I.get<AuthCubit>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      bloc: _authCubit,
      listener: (context, state) {
        if (state is ErrorNotAuthorizedState){
          ErrorDialog.show(context, state.error);
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 28, left: 22,
                right: 22, bottom: 32
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Только вперед!",
                          style: TS.title.use(context.palette.text)),
                        8.v(),
                        Text(
                          "Войдите или создайте аккаунт, чтобы открыть мир бега по новому",
                          style: TS.text.use(context.palette.subText)
                        ),
                        24.v(),
                        InputField(
                          enable: state is! LoadingAuthState,
                          controller: _email,
                          label: "Почта",
                          hint: "Ваша почта",
                        ),
                        12.v(),
                        InputField(
                          enable: state is! LoadingAuthState,
                          controller: _password,
                          label: "Пароль",
                          hint: "**********",
                          enableObscure: true,
                        ),
                      ],
                    ),
                  ),
                  FilledButton(
                    onPressed: (state is! LoadingAuthState) ? () {
                      _authCubit.login(
                        LoginBody(
                            email: _email.text, password: _password.text
                        )
                      );
                    } : null,
                    child: Text("Войти")
                  ),
                  8.v(),
                  OutlinedButton(
                    onPressed: () {
                      context.router.replace(SignUpRoute());
                    },
                    child: Text("Создать аккаунт")
                  ),
                ],
              ),
            )
          )
        );
      }
    );
  }
}