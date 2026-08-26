import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:basic_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:basic_mobile/features/auth/domain/usecases/logout_usecase.dart';
import 'package:basic_mobile/features/profile/presentation/bloc/profile_event.dart';
import 'package:basic_mobile/features/profile/presentation/bloc/profile_state.dart';

/// BLoC for profile feature
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final LogoutUseCase logoutUseCase;
  final AuthRepository authRepository;

  ProfileBloc({
    required this.logoutUseCase,
    required this.authRepository,
  }) : super(const ProfileInitial()) {
    on<LoadProfileData>(_onLoadProfileData);
    on<ProfileLogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoadProfileData(
    LoadProfileData event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileLoading());
    
    final result = await authRepository.getCurrentUser();
    
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (user) {
        if (user != null) {
          emit(ProfileLoaded(user));
        } else {
          emit(const ProfileError('Usuario no encontrado'));
        }
      },
    );
  }

  Future<void> _onLogoutRequested(
    ProfileLogoutRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileLoading());
    
    final result = await logoutUseCase();
    
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (_) => emit(const ProfileLogoutSuccess()),
    );
  }
}

