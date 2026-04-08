import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../r.g.dart';

class ErrorViewPage extends StatelessWidget {
  final String? desc;
  final String? btnTitle;
  final VoidCallback? repeatClick;
  const ErrorViewPage({
    Key? key,
    this.desc,
    this.btnTitle,
    this.repeatClick,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: repeatClick,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(
                R.svg.asset.icon_error_refresh_btn.assetName,
                package: R.package,
              ),
            ),
            Text(
              btnTitle ?? 'No internet connection',
              style: const TextStyle(
                color: Color(0xff373537),
                fontWeight: FontWeight.w400,
                fontSize: 15,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}
