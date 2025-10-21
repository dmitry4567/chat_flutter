import 'package:chat_app/core/usecase/usecase.dart';
import 'package:chat_app/core/utils/typedefs.dart';
import 'package:chat_app/features/home/domain/entity/banner.dart';
import 'package:chat_app/features/home/domain/repository/home_repository.dart';

class GetBanners extends UseCaseWithoutParams<List<BannerEntity>> {
  const GetBanners({required this.repository});

  final HomeRepository repository;

  @override
  ResultFuture<List<BannerEntity>> call() async => repository.getBanners();
}
