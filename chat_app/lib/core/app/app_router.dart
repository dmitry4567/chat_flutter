import 'package:auto_route/auto_route.dart';
import 'package:chat_app/core/app/bottom_nav_bar.dart';
import 'package:chat_app/features/chat/presentation/pages/chat.dart';
import 'package:chat_app/features/delivery/delivery.dart';
import 'package:chat_app/features/home/presentation/pages/home.dart';
import 'package:chat_app/features/shop/shop.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      path: '/',
      page: DashboardRoute.page,
      children: [
        AutoRoute(path: 'home', page: HomeRoute.page),
        AutoRoute(path: 'delivery', page: DeliveryRoute.page),
        AutoRoute(path: 'shop', page: ShopRoute.page),
        AutoRoute(path: 'chat', page: ChatRoute.page),
      ],
    ),
  ];
}
