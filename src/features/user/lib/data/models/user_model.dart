import 'package:json_annotation/json_annotation.dart';
import 'package:user/domain/entities/user_entity.dart';
// import 'package:user/user.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate User entity from json and to json
part 'user_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class UserModel extends UserEntity {
  const UserModel({
    super.uid,
    super.profilePic,
    super.name,
    super.email,
    super.mobile,
    super.createdAt,
    super.bio,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
