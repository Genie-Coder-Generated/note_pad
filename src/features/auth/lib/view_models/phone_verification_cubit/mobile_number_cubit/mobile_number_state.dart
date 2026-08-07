part of 'mobile_number_cubit.dart';

abstract class MobileNumberState extends Equatable {
  const MobileNumberState();
}

class MobileNumberInitial extends MobileNumberState {
  @override
  List<Object> get props => [];
}

class MobileNumberValid extends MobileNumberState {
  final String mobileNumber;

  const MobileNumberValid({required this.mobileNumber});

  @override
  List<Object?> get props => [mobileNumber];
}

class MobileNumberInvalid extends MobileNumberState {
  final String message;

  const MobileNumberInvalid({required this.message});

  @override
  List<Object?> get props => [message];
}
