import 'package:auth/domain/entities/user_account_entity.dart';
import 'package:json_annotation/json_annotation.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate User entity from json and to json
part 'user_account_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class UserAccountModel extends UserAccountEntity {
  const UserAccountModel({
    super.uid,
    super.profilePic,
    super.name,
    super.email,
    super.mobile,
    super.isMobileVerified,
    super.isEmailVerified,
    super.createdAt,
    super.updatedAt,
    super.bio,
  });

  factory UserAccountModel.fromJson(Map<String, dynamic> json) =>
      _$UserAccountModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$UserAccountModelToJson(this);
}
