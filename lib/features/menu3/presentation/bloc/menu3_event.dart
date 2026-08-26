import 'package:equatable/equatable.dart';

/// Base class for menu3 events
abstract class Menu3Event extends Equatable {
  const Menu3Event();

  @override
  List<Object?> get props => [];
}

/// Event to load menu3 data
class LoadMenu3Data extends Menu3Event {
  const LoadMenu3Data();
}

