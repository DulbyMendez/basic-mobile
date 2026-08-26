import 'package:equatable/equatable.dart';

/// Base class for menu1 events
abstract class Menu1Event extends Equatable {
  const Menu1Event();

  @override
  List<Object?> get props => [];
}

/// Event to load menu1 data
class LoadMenu1Data extends Menu1Event {
  const LoadMenu1Data();
}

