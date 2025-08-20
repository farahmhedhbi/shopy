import 'package:flutter/material.dart';

import '../../../core/constant/app_color.dart';
import '../../../core/constant/app_fonts.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    this.textStyle,
    this.backgroundColor,
    this.foregroundColor,
    this.width,
    this.height,
    required this.onPressed,
  });

  final String label;
  final TextStyle? textStyle;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height ?? 55,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColor.primaryColor,
          foregroundColor: foregroundColor ?? AppColor.white,
          shadowColor: Colors.transparent,
          elevation: 0,
          textStyle: textStyle ??
              const TextStyle(
                color: AppColor.white,
                fontFamily: AppFonts.montserrat,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
        ),
        child: Text(label),
      ),
    );
  }
}
