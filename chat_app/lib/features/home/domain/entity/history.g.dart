// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HistoryEntityAdapter extends TypeAdapter<HistoryEntity> {
  @override
  final int typeId = 2;

  @override
  HistoryEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HistoryEntity(
      id: fields[0] as int,
      previewImage: fields[1] as String,
      viewed: fields[2] as bool,
      isBookmark: fields[3] as bool,
      position: fields[4] as String,
      title: fields[5] as String,
      slides: (fields[6] as List).cast<SlideEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, HistoryEntity obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.previewImage)
      ..writeByte(2)
      ..write(obj.viewed)
      ..writeByte(3)
      ..write(obj.isBookmark)
      ..writeByte(4)
      ..write(obj.position)
      ..writeByte(5)
      ..write(obj.title)
      ..writeByte(6)
      ..write(obj.slides);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HistoryEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SlideEntityAdapter extends TypeAdapter<SlideEntity> {
  @override
  final int typeId = 3;

  @override
  SlideEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SlideEntity(
      id: fields[0] as int,
      image: fields[1] as String,
      preTitle: fields[2] as String,
      text: fields[3] as String,
      buttonLink: fields[4] as String,
      textPosition: fields[5] as String,
      isButton: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, SlideEntity obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.image)
      ..writeByte(2)
      ..write(obj.preTitle)
      ..writeByte(3)
      ..write(obj.text)
      ..writeByte(4)
      ..write(obj.buttonLink)
      ..writeByte(5)
      ..write(obj.textPosition)
      ..writeByte(6)
      ..write(obj.isButton);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SlideEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoryEntity _$HistoryEntityFromJson(Map<String, dynamic> json) =>
    HistoryEntity(
      id: (json['id'] as num).toInt(),
      previewImage: json['preview_image'] as String,
      viewed: json['viewed'] as bool,
      isBookmark: json['is_bookmark'] as bool,
      position: json['position'] as String,
      title: json['title'] as String,
      slides: (json['slides'] as List<dynamic>)
          .map((e) => SlideEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HistoryEntityToJson(HistoryEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'preview_image': instance.previewImage,
      'viewed': instance.viewed,
      'is_bookmark': instance.isBookmark,
      'position': instance.position,
      'title': instance.title,
      'slides': instance.slides,
    };

SlideEntity _$SlideEntityFromJson(Map<String, dynamic> json) => SlideEntity(
      id: (json['id'] as num).toInt(),
      image: json['image'] as String,
      preTitle: json['pre_title'] as String,
      text: json['text'] as String,
      buttonLink: json['button_link'] as String,
      textPosition: json['text_position'] as String,
      isButton: json['is_button'] as bool,
    );

Map<String, dynamic> _$SlideEntityToJson(SlideEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'pre_title': instance.preTitle,
      'text': instance.text,
      'button_link': instance.buttonLink,
      'text_position': instance.textPosition,
      'is_button': instance.isButton,
    };
