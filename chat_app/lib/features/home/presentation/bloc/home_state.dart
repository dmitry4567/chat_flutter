part of 'home_bloc.dart';

class HomeState extends Equatable {
  const HomeState({
    this.history,
    this.banner,
    this.product,
    this.isLoading = false,
    this.error,
  });

  final List<HistoryEntity>? history;
  final List<BannerEntity>? banner;
  final List<ProductEntity>? product;
  final bool isLoading;
  final String? error;

  factory HomeState.initial() {
    return const HomeState(history: [], banner: [], product: []);
  }

  factory HomeState.loading() {
    return const HomeState(isLoading: true);
  }

  factory HomeState.error(String error) {
    return HomeState(error: error);
  }

  HomeState copyWith({
    List<HistoryEntity>? history,
    List<BannerEntity>? banner,
    List<ProductEntity>? product,
    bool? isLoading,
    String? error,
  }) {
    return HomeState(
      history: history ?? this.history,
      banner: banner ?? this.banner,
      product: product ?? this.product,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [history, banner, product, isLoading, error];
}
