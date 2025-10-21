import 'package:chat_app/core/utils/typedefs.dart';
import 'package:chat_app/features/home/domain/entity/banner.dart';
import 'package:chat_app/features/home/domain/entity/history.dart';
import 'package:chat_app/features/home/domain/entity/product.dart';

abstract class HomeRepository {
  ResultFuture<List<BannerEntity>> getBanners();
  ResultFuture<List<HistoryEntity>> getHistory();
  ResultFuture<List<ProductEntity>> getProducts();
}