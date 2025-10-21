import 'package:cached_network_image/cached_network_image.dart';
import 'package:chat_app/core/theme/font.dart';
import 'package:chat_app/core/theme/palete.dart';
import 'package:chat_app/features/home/domain/entity/product.dart';
import 'package:chat_app/core/theme/my_icons_icons.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProductWidget extends StatelessWidget {
  const ProductWidget({
    super.key,
    required this.product,
    required this.cardWidth,
  });

  final ProductEntity product;
  final double cardWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: cardWidth,
      margin: const EdgeInsets.only(right: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: cardWidth,
            height: cardWidth,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(11),
              child: CachedNetworkImage(
                imageUrl: product.image,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            product.title,
            style: AppTextStyle.labelXs,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${product.price} ₽/${product.unitText}",
                style: AppTextStyle.labelS,
              ),
              IconButton(
                onPressed: () {},
                padding: EdgeInsets.all(8),
                constraints: const BoxConstraints(),
                style: const ButtonStyle(
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                icon: Icon(MyIcons.f7, color: AppColors.crimson400, size: 16),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProductPlaceholderWidget extends StatelessWidget {
  const ProductPlaceholderWidget({super.key, required this.cardWidth});

  final double cardWidth;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Container(
        width: cardWidth,
        margin: const EdgeInsets.only(right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusDirectional.all(Radius.circular(11)),
              child: Container(
                color: Colors.white,
                width: cardWidth,
                height: cardWidth,
              ),
            ),
            const SizedBox(height: 5),
            Column(
              children: [
                Text(
                  "slef skebuf shiuef siuhefh shf\nfnsjkesjkeffuskefg sefguysyue fgy",
                  style: AppTextStyle.labelXs,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        "lsenflsnef",
                        style: AppTextStyle.labelS,
                        maxLines: 1,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(8),
                      child: Icon(
                        MyIcons.f5,
                        color: AppColors.crimson400,
                        size: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
