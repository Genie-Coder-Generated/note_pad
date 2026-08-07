part of 'email_bloc.dart';

abstract class EmailEvent extends Equatable {
  const EmailEvent();
}

class EmailChanged extends EmailEvent {
  final String email;

  const EmailChanged({required this.email});

  @override
  List<Object> get props => <Object>[email];
}
