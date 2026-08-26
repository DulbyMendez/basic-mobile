import 'package:equatable/equatable.dart';

/// Base class for menu3 states
abstract class Menu3State extends Equatable {
  const Menu3State();

  @override
  List<Object?> get props => [];
}

/// Initial state
class Menu3Initial extends Menu3State {
  const Menu3Initial();
}

/// Loaded state
class Menu3Loaded extends Menu3State {
  const Menu3Loaded();
}

