import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import 'newb_info_sheet_cancle_btn.dart';
import 'newb_info_sheet_header.dart';

class NewbInfoSheet extends StatelessWidget {
  const NewbInfoSheet({
    Key? key,
    required this.content,
    this.cancleView,
    this.headerTitle,
    this.cancleTitle,
    this.onTapHeader,
    this.onTapCancle,
    this.cancleTitleStyle,
    this.borderRadius = 13,
    this.coverView,
  }) : super(key: key);

  final Widget content;
  final Widget? cancleView;
  final String? headerTitle;
  final String? cancleTitle;
  final TextStyle? cancleTitleStyle;
  final double borderRadius;
  final VoidCallback? onTapHeader;
  final VoidCallback? onTapCancle;
  final Widget? coverView;

  @override
  Widget build(BuildContext context) {
    return coverView != null
        ? Stack(
            children: [
              _buildSheetBody(context),
              Positioned.fill(
                child: coverView!,
              ),
            ],
          )
        : _buildSheetBody(context);
  }

  _buildSheetBody(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Material(
              color: Colors.white,
              clipBehavior: Clip.antiAlias,
              borderRadius: BorderRadius.circular(13),
              child: Column(
                children: [
                  if (headerTitle != null)
                    NewbInfoSheetHeader(
                      headerTitle: headerTitle!,
                      onTapHeader: onTapHeader,
                    ),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height - 350),
                    child: SingleChildScrollView(
                      controller: ModalScrollController.of(context),
                      child: content,
                    ),
                  ),
                ],
              ),
            ),
            if (cancleView != null)
              cancleView!
            else
              NewbInfoSheetCancleBtn(
                cancleTitle: cancleTitle ?? '',
                borderRadius: borderRadius,
                onTapCancle: onTapCancle,
                cancleTitleStyle: cancleTitleStyle,
              ),
          ],
        ),
      ),
    );
  }
}

Future<T> showNewbInfoSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  String? headerTitle,
  String? cancleTitle,
  VoidCallback? onTapHeader,
  VoidCallback? onTapCancle,
  TextStyle cancleTitleStyle = const TextStyle(
    color: Color(0xff8D5FFF),
    fontWeight: FontWeight.w400,
    fontSize: 17,
  ),
  Widget? cancleView,
  double borderRadius = 13,
  bool enableDrag = true,
  bool isDismissible = true,
  Color? backgroundColor,
  Widget? coverView,
}) async {
  final result = await showCustomModalBottomSheet(
      context: context,
      builder: builder,
      enableDrag: enableDrag,
      isDismissible: isDismissible,
      containerWidget: (_, animation, child) => NewbInfoSheet(
            content: child,
            headerTitle: headerTitle,
            cancleTitle: cancleTitle,
            cancleTitleStyle: cancleTitleStyle,
            borderRadius: borderRadius,
            onTapHeader: onTapHeader,
            onTapCancle: onTapCancle,
            cancleView: cancleView,
            coverView: coverView,
          ),
      expand: false);

  return result;
}
