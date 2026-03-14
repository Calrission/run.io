import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:runio/core/extensions/sized_box_extension.dart';
import 'package:runio/core/widgets/error_placeholder_widget.dart';
import 'package:runio/core/widgets/loading_widget.dart';
import 'package:runio/presentation/bloc/profile_cubit/profile_cubit.dart';
import 'package:runio/presentation/pages/home/widgets/profile_widget.dart';
import 'package:runio/presentation/pages/home/widgets/targets_widget.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  HomePage({super.key});

  final _profileCubit = GetIt.I.get<ProfileCubit>();

  @override
  Widget build(BuildContext context) {
    _profileCubit.fetchProfile();

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              children: [
                18.v(),
                BlocBuilder<ProfileCubit, ProfileState>(
                  bloc: _profileCubit,
                  builder: (context, state) {
                    switch(state){
                      case ProfileInitialState():
                      case ProfileLoadingState():
                        return LoadingWidget();
                      case ProfileErrorState(error: var error):
                        return ErrorPlaceholderWidget(error: error);
                      case ProfileLoadedState(data: var profile):
                        return ProfileWidget(userEntity: profile);
                    }
                  },
                ),
                12.v(),
                TargetsWidget(),
              ]
            ),
          )
        )
      ),
    );
  }
}