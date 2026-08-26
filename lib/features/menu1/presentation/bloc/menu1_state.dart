import 'package:equatable/equatable.dart';

/// Base class for menu1 states
abstract class Menu1State extends Equatable {
  const Menu1State();

  @override
  List<Object?> get props => [];
}

/// Initial state
class Menu1Initial extends Menu1State {
  const Menu1Initial();
}

/// Loaded state
class Menu1Loaded extends Menu1State {
  const Menu1Loaded();
}

