import 'package:auto_route/auto_route.dart';
import 'package:chat_app/core/theme/font.dart';
import 'package:chat_app/core/theme/palete.dart';
import 'package:chat_app/features/home/presentation/bloc/home_bloc.dart';
import 'package:chat_app/features/home/presentation/widgets/banner_widget.dart';
import 'package:chat_app/features/home/presentation/widgets/history_widget.dart';
import 'package:chat_app/features/home/presentation/widgets/product_widget.dart';
import 'package:chat_app/core/theme/my_icons_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:badges/badges.dart' as badges;

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      context.read<HomeBloc>().add(FetchHistoryEvent());
      context.read<HomeBloc>().add(FetchBannerEvent());
      context.read<HomeBloc>().add(FetchProductEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = screenWidth * 0.304;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size(double.infinity, 44),
        child: SafeArea(
          child: Container(
            height: 44,
            padding: const EdgeInsets.only(left: 8, right: 8),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                IconButton(
                  onPressed: () {},
                  padding: EdgeInsets.all(8),
                  constraints: const BoxConstraints(),
                  style: const ButtonStyle(
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: Icon(MyIcons.f3),
                ),
                Text(
                  "Анна",
                  style: AppTextStyle.titleH4.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  padding: EdgeInsets.all(8),
                  constraints: const BoxConstraints(),
                  style: const ButtonStyle(
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: Icon(Icons.bookmark_outline_rounded, size: 30),
                ),
                badges.Badge(
                  position: badges.BadgePosition.custom(start: 20, bottom: 18),
                  badgeContent: Text(
                    '3',
                    style: AppTextStyle.labelXs.copyWith(
                      color: Colors.white,
                      height: 1.4,
                    ),
                  ),
                  child: IconButton(
                    onPressed: () {},
                    padding: EdgeInsets.all(8),
                    constraints: const BoxConstraints(),
                    style: const ButtonStyle(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    icon: Icon(MyIcons.f4),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<HomeBloc>().add(FetchHistoryEvent());
          context.read<HomeBloc>().add(FetchBannerEvent());
          context.read<HomeBloc>().add(FetchProductEvent());
        },
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.only(left: 15),
                height: 105,
                child: BlocBuilder<HomeBloc, HomeState>(
                  builder: (context, state) {
                    if (state.history!.isNotEmpty) {
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: state.history!.length,
                        itemBuilder: (context, index) {
                          return HistoryWidget(history: state.history![index]);
                        },
                      ).animate().fadeIn(duration: Duration(milliseconds: 500));
                    }
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return HistoryPlaceholderWidget();
                      },
                    );
                  },
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  if (state.banner!.isNotEmpty) {
                    return BannerWidget(banners: state.banner!);
                  }
                  return BannerPlaceholderWidget();
                },
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 25, left: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(10),
                        ),
                        color: AppColors.crimson400,
                      ),
                      child: Icon(MyIcons.f1, color: Colors.white, size: 18),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "Хит продаж",
                      style: AppTextStyle.titleH4.copyWith(height: 1.6),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: Duration(milliseconds: 500)),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: cardWidth + 84,
                margin: EdgeInsets.only(top: 10, left: 15),
                child: BlocBuilder<HomeBloc, HomeState>(
                  builder: (context, state) {
                    if (state.product!.isNotEmpty) {
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: state.product!.length,
                        itemBuilder: (context, index) {
                          return ProductWidget(
                            product: state.product![index],
                            cardWidth: cardWidth,
                          );
                        },
                      ).animate().fadeIn(duration: Duration(milliseconds: 500));
                    }
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return ProductPlaceholderWidget(cardWidth: cardWidth);
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
