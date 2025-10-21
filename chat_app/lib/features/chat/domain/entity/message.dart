import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'message.g.dart';

@HiveType(typeId: 1)
@JsonSerializable()
class MessageEntity extends Equatable {
  const MessageEntity({
    required this.id,
    required this.username,
    required this.text,
    required this.timestamp,
  });

  @HiveField(0)
  final String id;
  @HiveField(1)
  final String username;
  @HiveField(2)
  final String text;
  @HiveField(3)
  final DateTime timestamp;

  factory MessageEntity.fromJson(dynamic json) => _$MessageEntityFromJson(json);

  Map<String, dynamic> toJson() => _$MessageEntityToJson(this);

  @override
  List<Object?> get props => [id, username, text, timestamp];
}
