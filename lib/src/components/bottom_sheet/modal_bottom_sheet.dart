import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import 'modal_bottom_sheet_header.dart';

Future showModalBottomSheetView(
  BuildContext context, {
  bool enableDrag = true,
  bool expand = false,
  bool isDismissible = true,
  double spacingSpacing = 200,
  required Widget child,
  Widget? header, //如果设置了header 下面关于header的参数就失效了
  String? title,
  VoidCallback? onLeadingClick,
  VoidCallback? onTrailingClick,
  Widget? leading,
  Widget? trailing,
}) {
  return showMaterialModalBottomSheet(
    context: context,
    clipBehavior: Clip.antiAlias,
    backgroundColor: Colors.transparent,
    expand: expand,
    enableDrag: enableDrag,
    isDismissible: isDismissible,
    builder: (context) => ModalBottomSheet(
      child: child,
      header: header,
      spacingSpacing: spacingSpacing,
      enableDrag: enableDrag,
      title: title,
      leading: leading,
      trailing: trailing,
      onLeadingClick: onLeadingClick,
      onTrailingClick: onTrailingClick,
    ),
  );
}

class ModalBottomSheet extends StatelessWidget {
  const ModalBottomSheet({
    Key? key,
    this.spacingSpacing,
    required this.child,
    this.header,
    this.enableDrag,
    this.leading,
    this.trailing,
    this.title,
    this.onLeadingClick,
    this.onTrailingClick,
  }) : super(key: key);

  final Widget? header;
  final Widget child;
  final bool? enableDrag;

  final Widget? leading;
  final Widget? trailing;
  final String? title;
  final VoidCallback? onLeadingClick;
  final VoidCallback? onTrailingClick;

  /// 预留空间
  final double? spacingSpacing;

  @override
  Widget build(BuildContext context) {
    return Material(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (header != null)
                header!
              else
                ModalBottomSheetHeader(
                  enableDrag: enableDrag,
                  leading: leading,
                  trailing: trailing,
                  title: title,
                ),
              ConstrainedBox(
                constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height -
                        (spacingSpacing ?? 200)),
                child: child,
              ),
            ],
          ),
        ));
  }
}
