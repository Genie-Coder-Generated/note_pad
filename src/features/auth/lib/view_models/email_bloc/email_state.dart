part of 'email_bloc.dart';

class EmailState extends Equatable {
  final String email;
  const EmailState({this.email = ''});

  EmailState copyWith({String? email}) {
    return EmailState(email: email ?? this.email);
  }

  @override
  List<Object?> get props => [email];
}
