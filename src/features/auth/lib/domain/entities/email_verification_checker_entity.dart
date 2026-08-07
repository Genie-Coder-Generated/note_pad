import 'package:equatable/equatable.dart';

class EmailVerificationCheckerEntity extends Equatable {
  final String? email;
  final bool isVerified;

  const EmailVerificationCheckerEntity({this.isVerified = false, this.email});

  @override
  List<Object?> get props => [email, isVerified];
}

