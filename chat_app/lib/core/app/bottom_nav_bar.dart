import 'package:auto_route/auto_route.dart';
import 'package:chat_app/core/app/app_router.dart';
import 'package:chat_app/core/theme/font.dart';
import 'package:chat_app/core/theme/my_icons_icons.dart';
import 'package:chat_app/core/theme/palete.dart';
import 'package:flutter/material.dart';

@RoutePage()
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: AutoTabsScaffold(
        backgroundColor: Colors.transparent,
        routes: const [HomeRoute(), DeliveryRoute(), ShopRoute(), ChatRoute()],
        bottomNavigationBuilder: (_, tabsRouter) {
          return CustomBottomNavBar(
            currentIndex: tabsRouter.activeIndex,
            onTap: (index) => _handleTabTap(tabsRouter, index),
          );
        },
      ),
    );
  }

  void _handleTabTap(TabsRouter tabsRouter, int index) {
    if (tabsRouter.activeIndex == index) {
      tabsRouter.stackRouterOfIndex(index)?.popUntilRoot();
    } else {
      tabsRouter.setActiveIndex(index);
    }
  }
}

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 83,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(color: Colors.white),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavSection(startIndex: 0, itemCount: 2),
          const SizedBox(width: 40),
          _buildNavSection(startIndex: 2, itemCount: 2),
        ],
      ),
    );
  }

  Widget _buildNavSection({required int startIndex, required int itemCount}) {
    return Expanded(
      child: Row(
        children: List.generate(itemCount, (sectionIndex) {
          final index = startIndex + sectionIndex;
          return BottomNavItem(
            label: _getLabelForIndex(index),
            icon: _getIconForIndex(index),
            onTap: () => onTap(index),
            isSelected: currentIndex == index,
          );
        }),
      ),
    );
  }

  String _getLabelForIndex(int index) {
    switch (index) {
      case 0:
        return 'Главная';
      case 1:
        return 'Доставка';
      case 2:
        return 'Магазины';
      case 3:
        return 'Связаться';
      default:
        return '';
    }
  }

  IconData _getIconForIndex(int index) {
    switch (index) {
      case 0:
        return MyIcons.f6;
      case 1:
        return MyIcons.f8;
      case 2:
        return MyIcons.f5;
      case 3:
        return MyIcons.f9;
      default:
        return MyIcons.f6;
    }
  }
}

class BottomNavItem extends StatelessWidget {
  final VoidCallback onTap;
  final IconData icon;
  final String label;
  final bool isSelected;

  const BottomNavItem({
    super.key,
    required this.onTap,
    required this.icon,
    required this.label,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.crimson400 : AppColors.textPrimary;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 4),
              Text(
                label,
                style: AppTextStyle.labelXs.copyWith(height: 1.4, color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
