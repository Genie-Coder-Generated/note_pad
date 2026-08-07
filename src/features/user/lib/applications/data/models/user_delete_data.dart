import 'package:equatable/equatable.dart';

class UserDeleteData extends Equatable {
  final String userId;

  final String? imgUrl;

  const UserDeleteData({required this.userId, this.imgUrl});

  @override
  List<Object?> get props => [userId, imgUrl];
}
