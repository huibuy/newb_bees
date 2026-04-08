import 'package:flutter/material.dart';

class NewbInfoSheetCancleBtn extends StatelessWidget {
  const NewbInfoSheetCancleBtn({
    Key? key,
    this.cancleTitle = 'Cancel',
    this.borderRadius = 13,
    this.onTapCancle,
    this.cancleTitleStyle,
  }) : super(key: key);
  final String cancleTitle;
  final double borderRadius;
  final TextStyle? cancleTitleStyle;
  final VoidCallback? onTapCancle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTapCancle,
      child: Container(
        margin: EdgeInsets.only(
            top: 8, bottom: MediaQuery.of(context).size.height > 800 ? 0 : 8),
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Center(
          child: Text(
            cancleTitle,
            style: cancleTitleStyle ??
                const TextStyle(
                  color: Color(0xff8D5FFF),
                  fontWeight: FontWeight.w400,
                  fontSize: 17,
                ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ),
    );
  }
}
