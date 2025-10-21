import 'package:cached_network_image/cached_network_image.dart';
import 'package:chat_app/core/theme/font.dart';
import 'package:chat_app/core/theme/palete.dart';
import 'package:chat_app/features/home/domain/entity/history.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HistoryWidget extends StatelessWidget {
  const HistoryWidget({super.key, required this.history});

  final HistoryEntity history;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 5),
      child: Column(
        children: [
          Container(
            width: 63,
            height: 63,
            decoration: !history.viewed
                ? BoxDecoration(
                    border: Border.all(color: AppColors.grey200, width: 1),
                    borderRadius: BorderRadius.circular(100),
                  )
                : BoxDecoration(),
            padding: EdgeInsets.all(!history.viewed ? 1 : 0),
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: history.previewImage,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Expanded(
            child: Text(
              history.title,
              textAlign: TextAlign.center,
              style: AppTextStyle.labelXs,
              maxLines: 3,
            ),
          ),
        ],
      ),
    );
  }
}

class HistoryPlaceholderWidget extends StatelessWidget {
  const HistoryPlaceholderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: Container(
        width: 80,
        margin: const EdgeInsets.only(right: 5),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(100)),
              child: Container(width: 63, height: 63, color: Colors.white),
            ),
            const SizedBox(height: 5),
            Expanded(
              child: Text(
                "skehfg sgejyf\nsbefsfe",
                textAlign: TextAlign.center,
                style: AppTextStyle.labelXs,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
