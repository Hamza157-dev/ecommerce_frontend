import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/services/error_display_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_user/features/profile/domain/repositories/profile_repository.dart';
import 'package:ecommerce_user/features/profile/presentation/bloc/profile_event.dart';
import 'package:ecommerce_user/features/profile/presentation/bloc/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository profileRepository;
  final ErrorDisplayService errorDisplayService;

  ProfileBloc({
    required this.profileRepository,
    required this.errorDisplayService,
  }) : super(const ProfileState.initial()) {
    on<GetProfileEvent>(_onGetProfile);
    on<UpdateProfileEvent>(_onUpdateProfile);
  }

  Future<void> _onGetProfile(
    GetProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileState.loading());

    try {
      final user = await profileRepository.getProfile();
      emit(ProfileState.loaded(user: user));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ProfileState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onUpdateProfile(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileState.loading());

    try {
      final user = await profileRepository.updateProfile(event.request);
      emit(ProfileState.updated(user: user));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ProfileState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }
}
