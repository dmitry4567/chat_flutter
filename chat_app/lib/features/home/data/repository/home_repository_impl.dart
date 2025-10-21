import 'package:chat_app/core/failures/exceptions.dart';
import 'package:chat_app/core/failures/failures.dart';
import 'package:chat_app/core/network/network_info.dart';
import 'package:chat_app/core/utils/typedefs.dart';
import 'package:chat_app/features/home/data/datasource/home_local_datasource.dart';
import 'package:chat_app/features/home/data/datasource/home_remote_datasource.dart';
import 'package:chat_app/features/home/domain/entity/banner.dart';
import 'package:chat_app/features/home/domain/entity/history.dart';
import 'package:chat_app/features/home/domain/entity/product.dart';
import 'package:chat_app/features/home/domain/repository/home_repository.dart';
import 'package:dartz/dartz.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.networkInfo,
  });

  final HomeLocalDataSource localDataSource;
  final HomeRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  @override
  ResultFuture<List<BannerEntity>> getBanners() async {
    try {
      if (await networkInfo.isConnected) {
        try {
          final remoteBanner = await remoteDataSource.getBanners();

          await localDataSource.saveBanners(remoteBanner);

          return Right(remoteBanner);
        } on APIException catch (e) {
          final localBanner = await localDataSource.getBanners();

          if (localBanner.isNotEmpty) {
            return Right(localBanner);
          }
          return Left(ApiFailure.fromException(e));
        }
      } else {
        final localBanner = await localDataSource.getBanners();

        if (localBanner.isNotEmpty) {
          return Right(localBanner);
        }
        return Left(NoInternetFailure());
      }
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<List<HistoryEntity>> getHistory() async {
    try {
      if (await networkInfo.isConnected) {
        try {
          final remoteHistory = await remoteDataSource.getHistory();

          await localDataSource.saveHistory(remoteHistory);

          return Right(remoteHistory);
        } on APIException catch (e) {
          final localHistory = await localDataSource.getHistory();

          if (localHistory.isNotEmpty) {
            return Right(localHistory);
          }
          return Left(ApiFailure.fromException(e));
        }
      } else {
        final localHistory = await localDataSource.getHistory();

        if (localHistory.isNotEmpty) {
          return Right(localHistory);
        }
        return Left(NoInternetFailure());
      }
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<List<ProductEntity>> getProducts() async {
    try {
      if (await networkInfo.isConnected) {
        try {
          final remoteProducts = await remoteDataSource.getProducts();

          await localDataSource.saveProducts(remoteProducts);

          return Right(remoteProducts);
        } on APIException catch (e) {
          final localProducts = await localDataSource.getProducts();

          if (localProducts.isNotEmpty) {
            return Right(localProducts);
          }
          return Left(ApiFailure.fromException(e));
        }
      } else {
        final localProducts = await localDataSource.getProducts();

        if (localProducts.isNotEmpty) {
          return Right(localProducts);
        }
        return Left(NoInternetFailure());
      }
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }
}
