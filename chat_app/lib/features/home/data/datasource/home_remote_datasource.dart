import 'package:chat_app/core/api/api_client.dart';
import 'package:chat_app/core/constants/app_constants.dart';
import 'package:chat_app/core/failures/exceptions.dart';
import 'package:chat_app/features/home/domain/entity/banner.dart';
import 'package:chat_app/features/home/domain/entity/history.dart';
import 'package:chat_app/features/home/domain/entity/product.dart';
import 'package:dio/dio.dart';

abstract class HomeRemoteDataSource {
  Future<List<BannerEntity>> getBanners();
  Future<List<HistoryEntity>> getHistory();
  Future<List<ProductEntity>> getProducts();
}

class HomeRemoteDatasourceImpl implements HomeRemoteDataSource {
  final ApiClient apiClient;

  const HomeRemoteDatasourceImpl({required this.apiClient});

  @override
  Future<List<BannerEntity>> getBanners() async {
    try {
      final response = await apiClient.get(
        '${AppConstants.dfaMediaIp}/banners.json',
        options: Options(),
      );

      if (response.statusCode != 200) {
        throw APIException(
          message: response.data,
          statusCode: response.statusCode!,
        );
      }

      final data = (response.data['banners'] as List)
          .map((m) => BannerEntity.fromJson(m))
          .toList();

      return data;
    } on DioException catch (e) {
      throw convertDioErrorToFailure(e);
    }
  }

  @override
  Future<List<HistoryEntity>> getHistory() async {
    try {
      final response = await apiClient.get(
        '${AppConstants.dfaMediaIp}/story.json',
        options: Options(),
      );

      if (response.statusCode != 200) {
        throw APIException(
          message: response.data,
          statusCode: response.statusCode!,
        );
      }

      final data = (response.data['story'] as List)
          .map((m) => HistoryEntity.fromJson(m))
          .toList();

      return data;
    } on DioException catch (e) {
      throw convertDioErrorToFailure(e);
    }
  }

  @override
  Future<List<ProductEntity>> getProducts() async {
    try {
      final response = await apiClient.get(
        '${AppConstants.dfaMediaIp}/udachny/products.json',
        options: Options(),
      );

      if (response.statusCode != 200) {
        throw APIException(
          message: response.data,
          statusCode: response.statusCode!,
        );
      }

      final data = (response.data['products'] as List)
          .map((m) => ProductEntity.fromJson(m))
          .toList();

      return data;
    } on DioException catch (e) {
      throw convertDioErrorToFailure(e);
    }
  }
}
