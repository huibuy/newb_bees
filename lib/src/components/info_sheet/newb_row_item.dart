import 'package:flutter/material.dart';

class NewbRowItem extends StatelessWidget {
  const NewbRowItem({
    Key? key,
    required this.title,
    this.onTap,
    this.isShowLine = true,
    this.titleStyle = const TextStyle(
      color: Color(0xff232325),
      fontWeight: FontWeight.w600,
      fontSize: 17,
    ),
  }) : super(key: key);

  final String title;

  final TextStyle titleStyle;

  final bool isShowLine;

  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        children: [
          Offstage(
            offstage: !isShowLine,
            child: Container(
              height: 0.5,
              color: const Color(0xffD9E2F2),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
                  child: Text(
                    title,
                    style: titleStyle,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
