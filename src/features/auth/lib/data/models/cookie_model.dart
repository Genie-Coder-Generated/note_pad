import 'package:json_annotation/json_annotation.dart';

part 'cookie_model.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CookieModel {
  final String? id;

  CookieModel({
    this.id,
  });

  factory CookieModel.fromJson(Map<String, dynamic> json) =>
      _$CookieModelFromJson(json);

  Map<String, dynamic> toJson() => _$CookieModelToJson(this);
}
