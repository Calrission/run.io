part of 'profile_cubit.dart';

@immutable
sealed class ProfileState {}

final class ProfileInitialState extends ProfileState {}
final class ProfileLoadingState extends WithLoading implements ProfileState {}
final class ProfileErrorState extends WithError implements ProfileState {
  ProfileErrorState({required super.error});

}
final class ProfileLoadedState extends WithDataState<UserEntity> implements ProfileState {
  ProfileLoadedState({required super.data});
}
