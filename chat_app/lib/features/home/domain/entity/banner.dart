import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'banner.g.dart';

@HiveType(typeId: 4)
@JsonSerializable()
class BannerEntity extends Equatable {
  const BannerEntity({
    required this.id,
    required this.image,
    required this.link,
  });

  @HiveField(0)
  final int id;
  @HiveField(1)
  final String image;
  @HiveField(2)
  final String link;

  const BannerEntity.empty() : this(id: 0, image: '', link: '');

  factory BannerEntity.fromJson(Map<String, dynamic> json) =>
      _$BannerEntityFromJson(json);

  Map<String, dynamic> toJson() => _$BannerEntityToJson(this);

  @override
  List<Object?> get props => [id, image, link];
}
