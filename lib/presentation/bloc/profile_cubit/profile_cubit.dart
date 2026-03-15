import 'package:bloc/bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:meta/meta.dart';
import 'package:runio/core/bloc/with_data.dart';
import 'package:runio/core/bloc/with_error.dart';
import 'package:runio/core/bloc/with_loading.dart';
import 'package:runio/domain/entities/user_entity.dart';
import 'package:runio/domain/usecases/auth/get_user_use_case.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitialState());

  final GetUserUseCase _getUserUseCase = GetIt.I.get();

  void fetchProfile() async {
    try {
      emit(ProfileLoadingState());
      final profile = await _getUserUseCase.call();
      emit(ProfileLoadedState(data: profile));
    } on Object catch(e){
      emit(ProfileErrorState(error: e));
    }
  }
}
