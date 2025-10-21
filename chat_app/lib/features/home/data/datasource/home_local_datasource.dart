import 'package:chat_app/core/failures/exceptions.dart';
import 'package:chat_app/features/home/domain/entity/banner.dart';
import 'package:chat_app/features/home/domain/entity/history.dart';
import 'package:chat_app/features/home/domain/entity/product.dart';
import 'package:hive/hive.dart';

abstract class HomeLocalDataSource {
  Future<List<BannerEntity>> getBanners();
  Future<List<HistoryEntity>> getHistory();
  Future<List<ProductEntity>> getProducts();
  Future<void> saveHistory(List<HistoryEntity> history);
  Future<void> saveBanners(List<BannerEntity> banners);
  Future<void> saveProducts(List<ProductEntity> products);
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  const HomeLocalDataSourceImpl({
    required this.boxHistory,
    required this.boxBanner,
    required this.boxProduct,
  });

  final Box<HistoryEntity> boxHistory;
  final Box<BannerEntity> boxBanner;
  final Box<ProductEntity> boxProduct;

  @override
  Future<List<BannerEntity>> getBanners() async {
    try {
      return boxBanner.values.toList();
    } catch (e) {
      throw CacheException(message: e.toString());
    }
  }

  @override
  Future<List<HistoryEntity>> getHistory() async {
    try {
      return boxHistory.values.toList();
    } catch (e) {
      throw CacheException(message: e.toString());
    }
  }

  @override
  Future<List<ProductEntity>> getProducts() async {
    try {
      return boxProduct.values.toList();
    } catch (e) {
      throw CacheException(message: e.toString());
    }
  }

  @override
  Future<void> saveHistory(List<HistoryEntity> history) async {
    await boxHistory.clear();
    for (int i = 0; i < history.length; i++) {
      await boxHistory.put(i, history[i]);
    }
  }

  @override
  Future<void> saveBanners(List<BannerEntity> banners) async {
    await boxBanner.clear();
    for (int i = 0; i < banners.length; i++) {
      await boxBanner.put(i, banners[i]);
    }
  }

  @override
  Future<void> saveProducts(List<ProductEntity> products) async {
    await boxProduct.clear();
    for (int i = 0; i < products.length; i++) {
      await boxProduct.put(i, products[i]);
    }
  }
}
