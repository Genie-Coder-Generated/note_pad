import 'package:equatable/equatable.dart';

class UserDeleteImage extends Equatable {
  final String? userId;

  final String? imgUrl;

  const UserDeleteImage({this.userId, this.imgUrl});

  @override
  List<Object?> get props => [userId, imgUrl];
}
