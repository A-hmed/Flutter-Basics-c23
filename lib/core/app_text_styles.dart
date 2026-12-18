import 'package:flutter/material.dart';
import 'package:flutter_basics_c23/core/app_colors.dart';

abstract final class AppTextStyles {
  static const whiteMedium48 = TextStyle(
    fontSize: 48,
    color: AppColors.white,
    fontWeight: FontWeight.w500,
  );
  static const white32 = TextStyle(fontSize: 32, color: AppColors.white);
  static const lightBlueMedium24 = TextStyle(
    fontSize: 24,
    color: AppColors.lightBlue,
    fontWeight: FontWeight.w500,
  );
  static const blackSemiBold32 = TextStyle(
    fontSize: 32,
    color: XOColors.black,
    fontWeight: FontWeight.w600,
  );
  static const whiteBold36 = TextStyle(
    fontSize: 36,
    color: XOColors.white,
    fontWeight: FontWeight.bold,
  );
}
