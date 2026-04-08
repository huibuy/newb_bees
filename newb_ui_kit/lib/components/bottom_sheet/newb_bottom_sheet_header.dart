import 'package:flutter/material.dart';
import 'package:newb_ui_kit/r.g.dart';

import '../../theme.dart';
import '../button/rounded_icon_button.dart';

enum NewbBottomSheetHeaderButtonStyle { outline, solid }

enum NewbBottomSheetHeaderStyle {
  leftCloseRightDone,
  onlyRightClose,
  onlyRightDone,
  onlyLeftColse,
}

extension NewbBottomSheetHeaderButtonStyleExt
    on NewbBottomSheetHeaderButtonStyle {
  String get closeIcon {
    switch (this) {
      case NewbBottomSheetHeaderButtonStyle.outline:
        return R.svg.asset.icon_close.assetName;
      case NewbBottomSheetHeaderButtonStyle.solid:
        return R.svg.asset.icon_close_rounded.assetName;
    }
  }

  String get doneIcon {
    switch (this) {
      case NewbBottomSheetHeaderButtonStyle.outline:
        return R.svg.asset.icon_confirm.assetName;
      case NewbBottomSheetHeaderButtonStyle.solid:
        return R.svg.asset.icon_confirm_rounded.assetName;
    }
  }

  String? get doneDisabledIcon {
    switch (this) {
      case NewbBottomSheetHeaderButtonStyle.outline:
        return null;
      case NewbBottomSheetHeaderButtonStyle.solid:
        return R.svg.asset.icon_confirm_rounded_disable.assetName;
    }
  }

  double get verticalPadinng {
    switch (this) {
      case NewbBottomSheetHeaderButtonStyle.outline:
        return 12;
      case NewbBottomSheetHeaderButtonStyle.solid:
        return 20;
    }
  }

  double get horizontalPadinng {
    switch (this) {
      case NewbBottomSheetHeaderButtonStyle.outline:
        return 12;
      case NewbBottomSheetHeaderButtonStyle.solid:
        return 16;
    }
  }
}

class NewbBottomSheetHeader extends StatelessWidget {
  const NewbBottomSheetHeader({
    Key? key,
    this.title,
    this.buttonStyle = NewbBottomSheetHeaderButtonStyle.outline,
    this.style = NewbBottomSheetHeaderStyle.onlyRightClose,
    this.onClose,
    this.onDone,
  }) : super(key: key);

  final String? title;
  final NewbBottomSheetHeaderButtonStyle buttonStyle;
  final NewbBottomSheetHeaderStyle style;
  final VoidCallback? onClose;
  final VoidCallback? onDone;

  @override
  Widget build(BuildContext context) {
    final closeButton = RoundedIconButton(
      icon: buttonStyle.closeIcon,
      onPressed: () {
        Navigator.of(context).pop();
        if (onClose != null) onClose!();
      },
    );

    final doneButton = RoundedIconButton(
      icon: buttonStyle.doneIcon,
      disabledIcon: buttonStyle.doneDisabledIcon,
      onPressed: onDone,
    );

    final titleWidget = Center(
      child: DefaultTextStyle(
        style: TextStyle(
          color: NewbUIKitThemeData.newbBaseTheme.text00,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
        textAlign: TextAlign.center,
        child: Text(title ?? ''),
      ),
    );

    Widget child;
    switch (style) {
      case NewbBottomSheetHeaderStyle.leftCloseRightDone:
        child = Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            closeButton,
            Expanded(
              child: titleWidget,
            ),
            doneButton
          ],
        );
        break;
      case NewbBottomSheetHeaderStyle.onlyRightClose:
        child = Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(
              width: 30,
            ),
            Expanded(
              child: titleWidget,
            ),
            closeButton,
          ],
        );
        break;
      case NewbBottomSheetHeaderStyle.onlyRightDone:
        child = Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(
              width: 30,
            ),
            Expanded(
              child: titleWidget,
            ),
            doneButton,
          ],
        );
        break;
      case NewbBottomSheetHeaderStyle.onlyLeftColse:
        child = Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [closeButton],
        );
        break;
    }
    return SizedBox(
      height: 30,
      child: child,
    );
  }
}
