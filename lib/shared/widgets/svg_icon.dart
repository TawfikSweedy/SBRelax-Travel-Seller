import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A square SVG icon from the design. Keeps its own colours unless [color]
/// is given.
class SvgIcon extends StatelessWidget {
  const SvgIcon(this.path, {super.key, this.size = 16, this.color});

  final String path;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      path,
      width: size.w,
      height: size.w,
      colorFilter:
          color == null ? null : ColorFilter.mode(color!, BlendMode.srcIn),
    );
  }
}
