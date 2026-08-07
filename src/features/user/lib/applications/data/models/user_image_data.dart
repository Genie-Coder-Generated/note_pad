import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';

class UserImageData extends Equatable {
  final String? userId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const UserImageData({
    this.userId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [userId, pickedFile, onProgress];
}
