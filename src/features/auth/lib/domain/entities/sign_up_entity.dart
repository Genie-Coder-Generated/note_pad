import 'package:json_annotation/json_annotation.dart';

part 'sign_up_entity.g.dart';

// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SignUpEntity {
  final String name;
  final String email;
  final String password;

  SignUpEntity(
      {required this.name, required this.email, required this.password});

  factory SignUpEntity.fromJson(Map<String, dynamic> json) =>
      _$SignUpEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpEntityToJson(this);
}
