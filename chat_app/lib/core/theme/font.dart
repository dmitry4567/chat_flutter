import 'package:chat_app/core/theme/palete.dart';
import 'package:flutter/painting.dart';

class AppTextStyle {
  static TextStyle titleH4 = TextStyle(
    fontSize: 16,
    color: AppColors.textPrimary,
    fontFamily: "Stolzl",
    fontWeight: FontWeight.bold,
  );
  static TextStyle labelS = TextStyle(
    fontSize: 12,
    fontFamily: "Stolzl",
    color: AppColors.crimson400,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );
  static TextStyle labelXs = TextStyle(
    fontSize: 10,
    color: AppColors.textPrimary,
    fontFamily: "Stolzl",
    fontWeight: FontWeight.w400,
    overflow: TextOverflow.ellipsis,
    height: 1.2,
  );
}
