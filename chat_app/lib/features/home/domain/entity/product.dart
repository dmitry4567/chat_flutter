import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product.g.dart';

@HiveType(typeId: 5)
@JsonSerializable(fieldRename: FieldRename.snake)
class ProductEntity extends Equatable {
  const ProductEntity({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    this.salePrice,
    required this.unit,
    required this.unitText,
  });

  @HiveField(0)
  final int id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String image;
  @HiveField(3)
  final int price;
  @HiveField(4)
  final int? salePrice;
  @HiveField(5)
  final int unit;
  @HiveField(6)
  final String unitText;

  factory ProductEntity.fromJson(Map<String, dynamic> json) =>
      _$ProductEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProductEntityToJson(this);

  @override
  List<Object?> get props => [
    id,
    title,
    image,
    price,
    salePrice,
    unit,
    unitText,
  ];
}
