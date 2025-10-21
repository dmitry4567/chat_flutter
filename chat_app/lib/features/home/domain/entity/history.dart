import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'history.g.dart';

@HiveType(typeId: 2)
@JsonSerializable(fieldRename: FieldRename.snake)
class HistoryEntity extends Equatable {
  const HistoryEntity({
    required this.id,
    required this.previewImage,
    required this.viewed,
    required this.isBookmark,
    required this.position,
    required this.title,
    required this.slides,
  });

  const HistoryEntity.placeholder()
    : this(
        id: 0,
        previewImage: "",
        viewed: false,
        isBookmark: false,
        position: "",
        title: "fksube suie sefseseff",
        slides: const [],
      );

  @HiveField(0)
  final int id;
  @HiveField(1)
  final String previewImage;
  @HiveField(2)
  final bool viewed;
  @HiveField(3)
  final bool isBookmark;
  @HiveField(4)
  final String position;
  @HiveField(5)
  final String title;
  @HiveField(6)
  final List<SlideEntity> slides;

  factory HistoryEntity.fromJson(Map<String, dynamic> json) =>
      _$HistoryEntityFromJson(json);

  Map<String, dynamic> toJson() => _$HistoryEntityToJson(this);

  @override
  List<Object?> get props => [
    id,
    previewImage,
    viewed,
    isBookmark,
    position,
    title,
    slides,
  ];
}

@HiveType(typeId: 3)
@JsonSerializable(fieldRename: FieldRename.snake)
class SlideEntity extends Equatable {
  const SlideEntity({
    required this.id,
    required this.image,
    required this.preTitle,
    required this.text,
    required this.buttonLink,
    required this.textPosition,
    required this.isButton,
  });

  @HiveField(0)
  final int id;
  @HiveField(1)
  final String image;
  @HiveField(2)
  final String preTitle;
  @HiveField(3)
  final String text;
  @HiveField(4)
  final String buttonLink;
  @HiveField(5)
  final String textPosition;
  @HiveField(6)
  final bool isButton;

  factory SlideEntity.fromJson(Map<String, dynamic> json) =>
      _$SlideEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SlideEntityToJson(this);

  @override
  List<Object?> get props => [
    id,
    image,
    preTitle,
    text,
    buttonLink,
    textPosition,
    isButton,
  ];
}
