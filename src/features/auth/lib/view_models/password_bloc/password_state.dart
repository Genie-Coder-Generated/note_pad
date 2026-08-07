part of 'password_bloc.dart';

class PasswordState extends Equatable {
  final String password;
  const PasswordState({this.password = ''});

  PasswordState copyWith({String? password}) {
    return PasswordState(password: password ?? this.password);
  }

  @override
  List<Object?> get props => [password];
}
