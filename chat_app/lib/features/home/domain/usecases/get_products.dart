import 'package:chat_app/core/usecase/usecase.dart';
import 'package:chat_app/core/utils/typedefs.dart';
import 'package:chat_app/features/home/domain/entity/product.dart';
import 'package:chat_app/features/home/domain/repository/home_repository.dart';

class GetProducts extends UseCaseWithoutParams<List<ProductEntity>> {
  const GetProducts({required this.repository});

  final HomeRepository repository;

  @override
  ResultFuture<List<ProductEntity>> call() async => repository.getProducts();
}
