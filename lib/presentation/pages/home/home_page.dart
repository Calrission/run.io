import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:runio/presentation/bloc/auth_cubit/auth_cubit.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: FilledButton(onPressed: (){
          GetIt.I.get<AuthCubit>().logout();
        }, child: Text("logout")),
      ),
    );
  }
}