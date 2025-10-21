import 'package:chat_app/core/usecase/usecase.dart';
import 'package:chat_app/core/utils/typedefs.dart';
import 'package:chat_app/features/home/domain/entity/history.dart';
import 'package:chat_app/features/home/domain/repository/home_repository.dart';

class GetHistory extends UseCaseWithoutParams<List<HistoryEntity>> {
  const GetHistory({required this.repository});

  final HomeRepository repository;

  @override
  ResultFuture<List<HistoryEntity>> call() async => repository.getHistory();
}
