import 'package:json_annotation/json_annotation.dart';

part 'countryModel.g.dart';

@JsonSerializable()
class Country{
   final int id;
   String name;
   @JsonKey(name: 'iso_code_2')
   String isoCode2;
   @JsonKey(name: 'iso_code_3')
   String isoCode3;
   String? flag;
   @JsonKey(name: 'created_at')
   String? createdAt;
   @JsonKey(name: 'updated_at')
   String? updatedAt;

   Country({required this.id,
      required this.name,
      required this.isoCode2,
      required this.isoCode3,
      this.flag,
      this.createdAt,
      this.updatedAt});

   factory Country.fromJson(Map<String, dynamic> json) =>
       _$CountryFromJson(json);

   Map<String, dynamic> toJson() => _$CountryToJson(this);
}