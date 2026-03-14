import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:runio/core/extensions/sized_box_extension.dart';
import 'package:runio/core/widgets/error_dialog.dart';
import 'package:runio/domain/entities/register_body.dart';
import 'package:runio/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:runio/presentation/router/app_router.dart';
import 'package:runio/presentation/theme/app_theme_extension.dart';
import 'package:runio/presentation/theme/text_styles.dart';
import 'package:runio/presentation/widgets/input_field.dart';

@RoutePage()
class SignUpPage extends StatelessWidget {
  SignUpPage({super.key});

  final email = TextEditingController();
  final password = TextEditingController();
  final name = TextEditingController();
  final passwordConfirm = TextEditingController();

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
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Создать аккаунт", style: TS.title.use(
                              context.palette.text)),
                          24.v(),
                          InputField(
                            enable: state is! LoadingAuthState,
                            controller: email,
                            label: "Почта",
                            hint: "Ваша почта",
                          ),
                          12.v(),
                          InputField(
                            enable: state is! LoadingAuthState,
                            controller: name,
                            label: "Имя",
                            hint: "Ваше имя или псевдоним",
                          ),
                          12.v(),
                          InputField(
                            enable: state is! LoadingAuthState,
                            controller: password,
                            label: "Пароль",
                            hint: "**********",
                            enableObscure: true,
                          ),
                          12.v(),
                          InputField(
                            enable: state is! LoadingAuthState,
                            controller: passwordConfirm,
                            label: "Повторите пароль",
                            hint: "**********",
                            enableObscure: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                  8.v(),
                  FilledButton(
                    onPressed: (state is! LoadingAuthState) ? () {
                      _authCubit.register(
                        RegisterBody(
                          username: name.text,
                          email: email.text,
                          password: password.text,
                          passwordConfirm: passwordConfirm.text
                        )
                      );
                    } : null,
                    child: Text("Зарегистрироваться")
                  ),
                  8.v(),
                  OutlinedButton(
                    onPressed: () {
                      context.router.replace(LoginRoute());
                    },
                    child: Text("Вернуться ко входу")
                  ),
                ],
              ),
            )
          )
        );
      },
    );
  }
}