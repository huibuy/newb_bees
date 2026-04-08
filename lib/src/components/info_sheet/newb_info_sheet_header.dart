import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:newb_bees/r.g.dart';

class NewbInfoSheetHeader extends StatelessWidget {
  const NewbInfoSheetHeader({
    Key? key,
    this.onTapHeader,
    this.headerTitle = '',
  }) : super(key: key);

  final String headerTitle;
  final VoidCallback? onTapHeader;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Stack(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 24, bottom: 15),
                child: Text(
                  headerTitle,
                  style: const TextStyle(
                    color: Color(0xff373537),
                    fontWeight: FontWeight.w600,
                    fontSize: 17,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ),
          ],
        ),
        Positioned(
          right: 8,
          top: 8,
          child: IconButton(
            onPressed: () async {
              Navigator.of(context).pop();
              if (onTapHeader != null) {
                onTapHeader!();
              }
            },
            icon: SvgPicture.asset(
              R.svg.asset.icon_newb_info_sheet_close_btn.assetName,
              package: R.package,
            ),
            splashRadius: 0.00001,
          ),
        )
      ]),
    );
  }
}
