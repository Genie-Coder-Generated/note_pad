import 'package:equatable/equatable.dart';
import 'package:image_uploader/image_uploader.dart';
import 'package:json_annotation/json_annotation.dart';

// import 'package:user/user.dart';

// Auto generate User entity from json and to json
part 'user_account_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class UserAccountEntity extends Equatable {
  // todo! create your required fields

  final String? uid;

  final String? profilePic;

  final String? name;

  final String? email;

  final String? mobile;
  final bool? isMobileVerified;
  final bool? isEmailVerified;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  final String? bio;

  const UserAccountEntity({
    this.uid,
    this.profilePic,
    this.name,
    this.email,
    this.mobile,
    this.isMobileVerified,
    this.isEmailVerified,
    this.createdAt,
    this.updatedAt,
    this.bio,
  });

  UserAccountEntity copyWith({
    String? uid,
    String? profilePic,
    String? name,
    String? email,
    String? mobile,
    bool? isMobileVerified,
    bool? isEmailVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? bio,
  }) {
    return UserAccountEntity(
      uid: uid ?? this.uid,
      profilePic: profilePic ?? this.profilePic,
      name: name ?? this.name,
      email: email ?? this.email,
      mobile: mobile ?? this.mobile,
      isMobileVerified: isMobileVerified ?? this.isMobileVerified,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      bio: bio ?? this.bio,
    );
  }

  UserAccountEntity copyWithImageInfo({
    required UserAccountEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      uid: fileResponseEntity?.fileName,
      profilePic: fileResponseEntity?.imgUrl,
    );
  }

  factory UserAccountEntity.fromJson(Map<String, dynamic> json) =>
      _$UserAccountEntityFromJson(json);

  Map<String, dynamic> toJson() => _$UserAccountEntityToJson(this);

  @override
  List<Object?> get props => [
    uid,
    profilePic,
    name,
    email,
    mobile,
    bio,
    isMobileVerified,
    isEmailVerified,
    createdAt,
    updatedAt,
  ];
}
