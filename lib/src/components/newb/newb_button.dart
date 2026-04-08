import 'package:flutter/material.dart';

class NewbButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  final bool loading;

  final double radius;
  final double height;
  final BorderSide? borderSide;
  final Color titleColor;
  final Color backgroundColor;
  final Color highlightColor;
  final Color disabledColor;

  const NewbButton({
    Key? key,
    required this.title,
    this.onPressed,
    this.loading = false,
    this.radius = 4,
    this.borderSide,
    this.titleColor = Colors.white,
    this.height = 44,
    this.backgroundColor = const Color(0xFF6968AA),
    this.highlightColor = const Color(0xFF453195),
    this.disabledColor = const Color(0xFFE8E8E8),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minWidth: 160,
      ),
      height: height,
      child: ElevatedButton(
        onPressed: loading ? () {} : onPressed,
        style: ButtonStyle(
            elevation: MaterialStateProperty.all(0),
            backgroundColor: MaterialStateProperty.resolveWith<Color>(
              (Set<MaterialState> states) {
                if (states.contains(MaterialState.pressed)) {
                  return highlightColor;
                }
                if (states.contains(MaterialState.disabled)) {
                  return disabledColor;
                }
                return backgroundColor;
              },
            ),
            shape: MaterialStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius),
                side: BorderSide.none,
              ),
            ),
            splashFactory: NoSplash.splashFactory,
            side: null != borderSide
                ? MaterialStateProperty.all(borderSide)
                : null),
        child: loading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                  backgroundColor: Colors.white.withOpacity(0.2),
                ),
              )
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  title,
                  style: TextStyle(
                    color: titleColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
      ),
    );
  }
}
