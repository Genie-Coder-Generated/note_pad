import 'package:json_annotation/json_annotation.dart';

part 'cookie_entity.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CookieEntity {
  final String? id;

  CookieEntity({
    this.id,
  });

  factory CookieEntity.fromJson(Map<String, dynamic> json) =>
      _$CookieEntityFromJson(json);

  Map<String, dynamic> toJson() => _$CookieEntityToJson(this);
}
