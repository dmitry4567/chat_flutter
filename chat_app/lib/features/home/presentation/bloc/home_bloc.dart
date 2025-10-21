import 'package:bloc/bloc.dart';
import 'package:chat_app/features/home/domain/entity/banner.dart';
import 'package:chat_app/features/home/domain/entity/history.dart';
import 'package:chat_app/features/home/domain/entity/product.dart';
import 'package:chat_app/features/home/domain/usecases/get_banners.dart';
import 'package:chat_app/features/home/domain/usecases/get_history.dart';
import 'package:chat_app/features/home/domain/usecases/get_products.dart';
import 'package:equatable/equatable.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetBanners getBanners;
  final GetHistory getHistory;
  final GetProducts getProducts;

  HomeBloc({
    required this.getBanners,
    required this.getHistory,
    required this.getProducts,
  }) : super(HomeState.initial()) {
    on<FetchBannerEvent>(_fetchBanner);
    on<FetchHistoryEvent>(_fetchHistory);
    on<FetchProductEvent>(_fetchProduct);
  }

  Future<void> _fetchBanner(
    FetchBannerEvent event,
    Emitter<HomeState> emit,
  ) async {
    final result = await getBanners();

    result.fold(
      (error) => emit(state.copyWith(banner: [])),
      (banners) => emit(state.copyWith(banner: banners)),
    );
  }

  Future<void> _fetchHistory(
    FetchHistoryEvent event,
    Emitter<HomeState> emit,
  ) async {
    final result = await getHistory();

    result.fold(
      (error) => emit(state.copyWith(history: [])),
      (history) => emit(state.copyWith(history: history)),
    );
  }

  Future<void> _fetchProduct(
    FetchProductEvent event,
    Emitter<HomeState> emit,
  ) async {
    final result = await getProducts();

    result.fold(
      (_) => {},
      (products) => emit(state.copyWith(product: products)),
    );
  }
}
