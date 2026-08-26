import 'package:equatable/equatable.dart';

/// Base class for profile events
abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load profile data
class LoadProfileData extends ProfileEvent {
  const LoadProfileData();
}

/// Event to logout
class ProfileLogoutRequested extends ProfileEvent {
  const ProfileLogoutRequested();
}

