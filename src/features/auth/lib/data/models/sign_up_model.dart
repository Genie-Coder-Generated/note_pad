import 'package:auth/domain/entities/sign_up_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'sign_up_model.g.dart';

// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SignUpModel extends SignUpEntity {
  @override
  final String name;
  @override
  final String email;
  @override
  final String password;

  @override
  SignUpModel({required this.name, required this.email, required this.password})
      : super(name: name, email: email, password: password);

  factory SignUpModel.fromJson(Map<String, dynamic> json) =>
      _$SignUpModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SignUpModelToJson(this);
}
