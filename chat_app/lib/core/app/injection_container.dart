import 'package:chat_app/core/api/api_client.dart';
import 'package:chat_app/core/app/app_router.dart';
import 'package:chat_app/core/constants/app_constants.dart';
import 'package:chat_app/core/network/network_info.dart';
import 'package:chat_app/features/chat/data/datasource/chat_local_datasource.dart';
import 'package:chat_app/features/chat/data/datasource/chat_remote_datasource.dart';
import 'package:chat_app/features/chat/data/datasource/chat_socket_datasource.dart';
import 'package:chat_app/features/chat/data/repository/chat_repostiory_impl.dart';
import 'package:chat_app/features/chat/domain/entity/message.dart';
import 'package:chat_app/features/chat/domain/repository/chat_repostiory.dart';
import 'package:chat_app/features/chat/domain/usecases/connect_chat.dart';
import 'package:chat_app/features/chat/domain/usecases/get_messages.dart';
import 'package:chat_app/features/chat/domain/usecases/listen_connection.dart';
import 'package:chat_app/features/chat/domain/usecases/listen_message.dart';
import 'package:chat_app/features/chat/domain/usecases/send_message.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:chat_app/features/home/data/datasource/home_local_datasource.dart';
import 'package:chat_app/features/home/data/datasource/home_remote_datasource.dart';
import 'package:chat_app/features/home/data/repository/home_repository_impl.dart';
import 'package:chat_app/features/home/domain/entity/banner.dart';
import 'package:chat_app/features/home/domain/entity/history.dart';
import 'package:chat_app/features/home/domain/entity/product.dart';
import 'package:chat_app/features/home/domain/repository/home_repository.dart';
import 'package:chat_app/features/home/domain/usecases/get_banners.dart';
import 'package:chat_app/features/home/domain/usecases/get_history.dart';
import 'package:chat_app/features/home/domain/usecases/get_products.dart';
import 'package:chat_app/features/home/presentation/bloc/home_bloc.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';

final sl = GetIt.instance;

Future<void> init() async {
  final router = AppRouter();
  sl.registerLazySingleton(() => router);

  await Hive.initFlutter();
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

  sl.registerLazySingleton(() => Dio());

  sl.registerLazySingleton(() => ApiClient(dio: sl()));
  final apiClient = sl<ApiClient>();
  await apiClient.initialize('http://${AppConstants.baseIp}/');

  await chat();
  await home();
}

Future<void> chat() async {
  Hive.registerAdapter(MessageEntityAdapter());
  final boxMessage = await Hive.openBox<MessageEntity>(AppConstants.dbMessage);
  sl.registerSingleton<Box<MessageEntity>>(boxMessage);

  //datasource
  sl.registerLazySingleton<ChatLocalDataSource>(
    () => ChatLocalDatasourceImpl(boxMessage: sl()),
  );
  sl.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDatasourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<ChatSocketDataSource>(
    () => ChatSocketDataSourceImpl(),
  );

  //repository
  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(
      chatLocalDataSource: sl(),
      chatRemoteDataSource: sl(),
      chatSocketDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  //usecase
  sl.registerLazySingleton(() => ConnectChat(repository: sl()));
  sl.registerLazySingleton(() => GetMessages(repository: sl()));
  sl.registerLazySingleton(() => SendMessage(repository: sl()));
  sl.registerLazySingleton(() => ListenToConnectionState(sl()));
  sl.registerLazySingleton(() => ListenToMessages(sl()));

  //bloc
  sl.registerLazySingleton(
    () => ChatBloc(
      connectChat: sl(),
      sendMessage: sl(),
      getMessages: sl(),
      listenToConnectionState: sl(),
      listenToMessages: sl(),
    ),
  );
}

Future<void> home() async {
  Hive.registerAdapter(HistoryEntityAdapter());
  Hive.registerAdapter(SlideEntityAdapter());
  Hive.registerAdapter(BannerEntityAdapter());
  Hive.registerAdapter(ProductEntityAdapter());

  final boxHistory = await Hive.openBox<HistoryEntity>(AppConstants.dbHistory);
  sl.registerSingleton<Box<HistoryEntity>>(boxHistory);

  final boxBanner = await Hive.openBox<BannerEntity>(AppConstants.dbBanner);
  sl.registerSingleton<Box<BannerEntity>>(boxBanner);

  final boxProduct = await Hive.openBox<ProductEntity>(AppConstants.dbProduct);
  sl.registerSingleton<Box<ProductEntity>>(boxProduct);

  //datasource
  sl.registerLazySingleton<HomeLocalDataSource>(
    () => HomeLocalDataSourceImpl(
      boxHistory: sl(),
      boxBanner: sl(),
      boxProduct: sl(),
    ),
  );
  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDatasourceImpl(apiClient: sl()),
  );

  //repository
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  //usecase
  sl.registerLazySingleton(() => GetBanners(repository: sl()));
  sl.registerLazySingleton(() => GetHistory(repository: sl()));
  sl.registerLazySingleton(() => GetProducts(repository: sl()));

  //bloc
  sl.registerLazySingleton(
    () => HomeBloc(getBanners: sl(), getHistory: sl(), getProducts: sl()),
  );
}
