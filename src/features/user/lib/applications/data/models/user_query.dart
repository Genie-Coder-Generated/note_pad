import 'package:equatable/equatable.dart';

class UserQuery extends Equatable {
  final String? userId;

  const UserQuery({
    this.userId,
  });

  @override
  List<Object?> get props => [
        userId,
      ];
}
