import 'package:auth/domain/entities/token_entity.dart';
import 'package:json_annotation/json_annotation.dart';

// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

part 'current_user_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CurrentUserEntity {
  final String? uid;
  final String? name;
  final String? email;
  final String? mobile;
  final String? avatarUrl;
  final TokenEntity? tokenModel;
  final bool emailVerified;
  final bool isPhoneVerified;

  CurrentUserEntity({
    this.uid,
    this.name,
    this.email,
    this.mobile,
    this.avatarUrl,
    this.tokenModel,
    this.emailVerified = false,
    this.isPhoneVerified = false,
  });

  factory CurrentUserEntity.fromJson(Map<String, dynamic> json) =>
      _$CurrentUserEntityFromJson(json);

  Map<String, dynamic> toJson() => _$CurrentUserEntityToJson(this);

  @override
  String toString() {
    return '$CurrentUserEntity('
        ' name: $name,'
        ' email: $email,'
        ' mobile: $mobile,'
        ' avatarUrl: $avatarUrl,'
        ' tokenModel: $tokenModel,'
        ' emailVerified: $emailVerified,'
        ' isPhoneVerified: $isPhoneVerified,'
        ' uid: $uid)';
  }

  CurrentUserEntity copyWith({
    String? uid,
    String? name,
    String? email,
    String? mobile,
    String? avatarUrl,
    TokenEntity? tokenModel,
    bool? emailVerified,
    bool? isPhoneVerified,
  }) => CurrentUserEntity(
    uid: uid ?? this.uid,
    name: name ?? this.name,
    email: email ?? this.email,
    mobile: mobile ?? this.mobile,
    avatarUrl: avatarUrl ?? this.avatarUrl,
    tokenModel: tokenModel ?? this.tokenModel,
    emailVerified: emailVerified ?? this.emailVerified,
    isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
  );
}
