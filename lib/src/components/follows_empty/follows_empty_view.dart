import 'package:flutter/material.dart';
import 'package:newb_bees/src/components/newb/newb_button.dart';

class FollowsEmptyView extends StatelessWidget {
  const FollowsEmptyView({
    Key? key,
    required this.desc,
    required this.btnTitle,
    required this.descTip,
    required this.emptyWidget,
    this.btnBackgroundColor,
    this.onPressed,
  }) : super(key: key);

  final String desc;
  final String btnTitle;
  final String descTip;
  final Widget emptyWidget;
  final Color? btnBackgroundColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
            child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            emptyWidget,
            const SizedBox(
              height: 20,
            ),
            Text(
              desc,
              style: const TextStyle(
                color: Color(0xff6A6A6A),
                fontWeight: FontWeight.w600,
                fontSize: 17,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
            const SizedBox(
              height: 40,
            ),
          ],
        )),
        Positioned(
          left: 0,
          right: 0,
          bottom: 10,
          child: FollowsBottomView(
            btnTitle: btnTitle,
            descTip: descTip,
            onPressed: onPressed,
            btnBackgroundColor: btnBackgroundColor,
          ),
        )
      ],
    );
  }
}

class FollowsBottomView extends StatelessWidget {
  final String btnTitle;
  final String descTip;
  final VoidCallback? onPressed;
  final Color? btnBackgroundColor;
  const FollowsBottomView({
    Key? key,
    required this.btnTitle,
    required this.descTip,
    this.onPressed,
    this.btnBackgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 30,
      ),
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xffF4F6F9),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              descTip,
              style: const TextStyle(
                color: Color(0xff5F6DFF),
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 10,
            ),
            child: FractionallySizedBox(
              widthFactor: 1,
              child: NewbButton(
                title: btnTitle,
                radius: 8,
                height: 50,
                backgroundColor: btnBackgroundColor ?? const Color(0xFF8D5FFF),
                onPressed: onPressed,
              ),
            ),
          )
        ],
      ),
    );
  }
}
