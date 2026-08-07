import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/forgot_password_request_entity.dart';

part 'forgot_password_request_model.g.dart';

// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ForgotPasswordRequestModel extends ForgotPasswordRequestEntity {
  @override
  final String? email;
  @override
  final String? message;

  ForgotPasswordRequestModel({
    this.email,
    this.message,
  }) : super(
          email: email,
          message: message,
        );

  factory ForgotPasswordRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordRequestModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ForgotPasswordRequestModelToJson(this);
}
