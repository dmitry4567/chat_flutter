import 'package:cached_network_image/cached_network_image.dart';
import 'package:chat_app/core/theme/palete.dart';
import 'package:chat_app/features/home/domain/entity/banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BannerWidget extends StatefulWidget {
  const BannerWidget({super.key, required this.banners});

  final List<BannerEntity> banners;

  @override
  State<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<BannerWidget> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 15),
          height: 144,
          child: PageView.builder(
            itemCount: widget.banners.length,
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 15),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: CachedNetworkImage(
                    imageUrl: widget.banners[index].image,
                    fit: BoxFit.fill,
                  ),
                ),
              );
            },
          ),
        ).animate().fadeIn(duration: Duration(milliseconds: 500)),

        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.banners.length, (index) {
              return GestureDetector(
                onTap: () {
                  _pageController.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: _currentPage == index ? 32 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? AppColors.grey200
                        : AppColors.grey200.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              );
            }),
          ),
        ).animate().fadeIn(duration: Duration(milliseconds: 500)),
      ],
    );
  }
}

class BannerPlaceholderWidget extends StatelessWidget {
  const BannerPlaceholderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 15, left: 15, right: 15),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Container(
                width: double.infinity,
                height: 144,
                color: Colors.white,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.all(Radius.circular(14)),
                  child: Container(width: 32, height: 8, color: Colors.white),
                ),
                SizedBox(width: 6),
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.all(Radius.circular(14)),
                  child: Container(width: 8, height: 8, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
