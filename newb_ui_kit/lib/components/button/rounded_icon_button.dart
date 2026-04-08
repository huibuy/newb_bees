import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:newb_ui_kit/r.g.dart';

class RoundedIconButton extends StatelessWidget {
  const RoundedIconButton({
    Key? key,
    required this.icon,
    this.disabledIcon,
    this.onPressed,
    this.iconSize,
    this.size = 30,
  }) : super(key: key);

  final String icon;
  final String? disabledIcon;
  final VoidCallback? onPressed;
  final double? iconSize;
  final double size;

  @override
  Widget build(BuildContext context) {
    bool hasDisabledStyle = onPressed == null && disabledIcon != null;
    return SizedBox(
      height: size,
      width: size,
      child: InkWell(
        borderRadius: BorderRadius.circular(size / 2.0),
        onTap: onPressed,
        child: Ink(
          child: Center(
            child: SvgPicture.asset(
              hasDisabledStyle ? disabledIcon! : icon,
              package: R.package,
            ),
          ),
        ),
      ),
    );
  }
}
