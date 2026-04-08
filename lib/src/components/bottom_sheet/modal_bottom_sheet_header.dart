import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:newb_bees/r.g.dart';

class ModalBottomSheetHeader extends StatelessWidget {
  const ModalBottomSheetHeader({
    Key? key,
    this.leading,
    this.trailing,
    this.enableDrag,
    this.title,
    this.onLeadingClick,
    this.onTrailingClick,
  }) : super(key: key);

  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onLeadingClick;
  final VoidCallback? onTrailingClick;
  final bool? enableDrag;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 60,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (leading != null)
                  Expanded(
                    child: leading!,
                  )
                else
                  IconButton(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    constraints: const BoxConstraints(
                      minHeight: 30,
                      minWidth: 30,
                    ),
                    splashRadius: 10,
                    splashColor: Colors.transparent,
                    onPressed: () {
                      if (onLeadingClick != null) {
                        onLeadingClick!();
                      } else {
                        Navigator.of(context).pop();
                      }
                    },
                    icon: SvgPicture.asset(
                      R.svg.asset.icon_sheet_back.assetName,
                      package: R.package,
                    ),
                  ),
                if (trailing != null)
                  trailing!
                else
                  IconButton(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    splashRadius: 10,
                    splashColor: Colors.transparent,
                    onPressed: () {
                      if (onTrailingClick != null) {
                        onTrailingClick!();
                      } else {
                        Navigator.of(context).pop();
                      }
                    },
                    icon: SvgPicture.asset(
                      R.svg.asset.icon_newb_info_sheet_close_btn.assetName,
                      package: R.package,
                      width: 30,
                      height: 30,
                    ),
                  )
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(top: 10, bottom: 2),
            child: Container(
              width: 35,
              height: 4,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0xFFDEDEDE),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
