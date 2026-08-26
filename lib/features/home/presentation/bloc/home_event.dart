import 'package:equatable/equatable.dart';

/// Base class for home events
abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load home data
class LoadHomeData extends HomeEvent {
  const LoadHomeData();
}

