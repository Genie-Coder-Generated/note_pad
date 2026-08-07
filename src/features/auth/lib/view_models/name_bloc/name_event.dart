part of 'name_bloc.dart';

abstract class NameEvent extends Equatable {
  const NameEvent();
}

class NameChanged extends NameEvent {
  final String name;

  const NameChanged({required this.name});

  @override
  List<Object> get props => <Object>[name];
}
