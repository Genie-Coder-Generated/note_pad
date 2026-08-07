import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:user/user.dart';

// Auto generate User entity from json and to json
part 'user_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class UserEntity extends Equatable {
  // todo! create your required fields

  final String? uid;

  final String? profilePic;

  final String? name;

  final String? email;

  final String? mobile;

  final DateTime? createdAt;

  final String? bio;

  const UserEntity({
    this.uid,
    this.profilePic,
    this.name,
    this.email,
    this.mobile,
    this.createdAt,
    this.bio,
  });

  UserEntity copyWith({
    String? uid,
    String? profilePic,
    String? name,
    String? email,
    String? mobile,
    DateTime? createdAt,
    String? bio,
  }) {
    return UserEntity(
      uid: uid ?? this.uid,
      profilePic: profilePic ?? this.profilePic,
      name: name ?? this.name,
      email: email ?? this.email,
      mobile: mobile ?? this.mobile,
      createdAt: createdAt ?? this.createdAt,
      bio: bio ?? this.bio,
    );
  }

  UserEntity copyWithImageInfo({
    required UserEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      uid: fileResponseEntity?.fileName,
      profilePic: fileResponseEntity?.imgUrl,
    );
  }

  factory UserEntity.fromJson(Map<String, dynamic> json) =>
      _$UserEntityFromJson(json);

  Map<String, dynamic> toJson() => _$UserEntityToJson(this);

  @override
  List<Object?> get props => [
        uid,
        profilePic,
        name,
        email,
        mobile,
        createdAt,
        bio,
      ];
}
