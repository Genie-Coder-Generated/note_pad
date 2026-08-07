import 'package:equatable/equatable.dart';
import 'package:user/domain/entities/user_entity.dart';

import 'package:cross_file/cross_file.dart';

class UserFormData extends Equatable {
  final UserEntity userEntity;

  final XFile? pickedFile;

  const UserFormData({
    required this.userEntity,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [userEntity, pickedFile];
}
