part of 'name_bloc.dart';

abstract class NameState extends Equatable {
  const NameState();
}

class NameInitial extends NameState {
  @override
  List<Object> get props => [];
}

class NameLoaded extends NameState {
  final String name;

  const NameLoaded({required this.name});

  @override
  List<Object> get props => [name];
}
