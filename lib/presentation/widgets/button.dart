import 'package:flutter/material.dart';
import 'package:test_app/core/constant/app_color.dart';

class PrimaryButton extends StatelessWidget {
  final String text ;
  final VoidCallback onPressed ;
  final double? width;
  final double? height;
  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width = 303,
    this.height = 60});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: AppColor.primaryColor,
          foregroundColor: AppColor.white,
          padding: const EdgeInsets.all(16.0)
        ),
        child: Text(text),
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final String urlImage;
  final VoidCallback onPressed;
  const SecondaryButton({
    super.key,
    required this.urlImage,
    required this.onPressed
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 142,
      height: 60,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: AppColor.grey,
          foregroundColor: AppColor.white,
          padding: const EdgeInsets.all(16.0),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              urlImage,
              width: 15,
              height: 28,
            )
          ],
        ),
      ),
    );
  }
}