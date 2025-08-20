import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/constant/app_color.dart';
import '../../core/constant/app_image.dart';

class Logo extends StatelessWidget {
  const Logo({super.key, this.width, this.height, this.color});

  final double? width;
  final double? height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      AppImage.logo,
      width: width ?? 200,
      height: height ?? 70,
      colorFilter:
          ColorFilter.mode(color ?? AppColor.primaryColor, BlendMode.srcIn),
    );
  }
}
