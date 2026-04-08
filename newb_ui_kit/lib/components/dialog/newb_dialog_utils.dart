import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import '../../r.g.dart';
import '../../theme.dart';
import '../button/newb_outlined_button.dart';
import '../button/newb_general_button.dart';
import '../button/rounded_icon_button.dart';
import '../common/newb_layout_body.dart';

/// 对话框中的所有按钮样式类型枚举
enum DialogActionStyleType {
  mainFull, // 主背景色调
  grayFull, // 灰色背景色调
  grayDangerFull, // 灰色背景色调-红色危险文字
  mainOutline, // 主色调边框
  grayOutline, // 灰色色调边框
  blackText, // 主色调文字（无边框无背景）
  dangerText // 红色危险色调文字（无边框无背景）
}

/// @Title: 对话框工具类/// @Author: zhoubo
/// @CreateDate: 2022年12月15日15:04:48
class NewbDialogUtils {
  /// 没有按钮的弹框
  static void showNoBtnDialog(
    BuildContext context, {
    Widget? headIcon,
    String? title,
    String? content,
    Widget? customContent,
    EdgeInsets bodyPadding = const EdgeInsets.fromLTRB(24, 32, 24, 24),
    EdgeInsets? customContentPadding,
    bool? showCloseIcon,
    bool? clickMaskDismiss,
    bool? backDismiss,
    VoidCallback? onClose,
    // 如果内容是一段待翻译富文本的话，传下面的rich相关的两个参数,
    // contentIntlRichNameList:需要加粗的文案集合：['加粗1','加粗2'],传入的集合长度和下面方法的集合长度相同
    List<Object>? contentIntlRichNameList,
    // 带参数翻译文案的方法（加粗的部分需要使用返回的分隔符separator代替）：如：(separator)=>loc()!.remove_members_desc(separator, separator);
    String Function(String separator)? contentIntlRichTextFun,
  }) {
    // List<Object>? contentIntlRichNameList,
    //     String Function(List<Object> richNameList)? contentIntlRichTextFun,
    showDialogWithBottomBtn(context,
        headIcon: headIcon,
        title: title,
        content: content,
        customContent: customContent,
        bodyPadding: bodyPadding,
        customContentPadding: customContentPadding,
        contentIntlRichNameList: contentIntlRichNameList,
        contentIntlRichTextFun: contentIntlRichTextFun,
        showCloseIcon: showCloseIcon,
        clickMaskDismiss: clickMaskDismiss,
        backDismiss: backDismiss,
        onClose: onClose);
  }

  /// 一个按钮的弹框 (按钮默认主色背景)
  static void showOneBtnDialog(
    BuildContext context, {
    required String btnTitle,
    Widget? headIcon,
    String? title,
    String? content,
    Widget? customContent,
    EdgeInsets bodyPadding = const EdgeInsets.fromLTRB(24, 32, 24, 24),
    EdgeInsets? customContentPadding,
    bool? showCloseIcon,
    bool? clickMaskDismiss,
    bool? backDismiss,
    VoidCallback? onClose,
    DialogActionStyleType btnStyleType = DialogActionStyleType.mainFull,
    VoidCallback? onPressed,
    // 如果内容是一段待翻译富文本的话，传下面的rich相关的两个参数,
    // contentIntlRichNameList:需要加粗的文案集合：['加粗1','加粗2'],传入的集合长度和下面方法的集合长度相同
    List<Object>? contentIntlRichNameList,
    // 带参数翻译文案的方法（加粗的部分需要使用返回的分隔符separator代替）：如：(separator)=>loc()!.remove_members_desc(separator, separator);
    String Function(String separator)? contentIntlRichTextFun,
  }) {
    showDialogWithBottomBtn(context,
        headIcon: headIcon,
        title: title,
        content: content,
        customContent: customContent,
        bodyPadding: bodyPadding,
        customContentPadding: customContentPadding,
        contentIntlRichNameList: contentIntlRichNameList,
        contentIntlRichTextFun: contentIntlRichTextFun,
        showCloseIcon: showCloseIcon,
        clickMaskDismiss: clickMaskDismiss,
        backDismiss: backDismiss,
        onClose: onClose,
        actions: [
          getButtonByActionStyle(btnStyleType, btnTitle, onPressed: () {
            // 关闭弹框，如果有连续弹框需要关闭单个的话，使用tag
            SmartDialog.dismiss(status: SmartStatus.dialog);
            onPressed?.call();
          })
        ]);
  }

  /// 横向两个按钮的弹框
  /// (按钮默认左灰色右主色)
  static void showHorizontalTwoBtnDialog(
    BuildContext context, {
    required String leftBtnTitle,
    required String rightBtnTitle,
    Widget? headIcon,
    String? title,
    String? content,
    Widget? customContent,
    EdgeInsets bodyPadding = const EdgeInsets.fromLTRB(24, 32, 24, 24),
    EdgeInsets? customContentPadding,
    bool? showCloseIcon,
    bool? clickMaskDismiss,
    bool? backDismiss,
    VoidCallback? onClose,
    DialogActionStyleType leftBtnStyleType = DialogActionStyleType.grayFull,
    DialogActionStyleType rightBtnStyleType = DialogActionStyleType.mainFull,
    VoidCallback? onLeftPressed,
    VoidCallback? onRightPressed,
    // 如果内容是一段待翻译富文本的话，传下面的rich相关的两个参数,
    // contentIntlRichNameList:需要加粗的文案集合：['加粗1','加粗2'],传入的集合长度和下面方法的集合长度相同
    List<Object>? contentIntlRichNameList,
    // 带参数翻译文案的方法（加粗的部分需要使用返回的分隔符separator代替）：如：(separator)=>loc()!.remove_members_desc(separator, separator);
    String Function(String separator)? contentIntlRichTextFun,
  }) {
    showDialogWithBottomBtn(context,
        headIcon: headIcon,
        title: title,
        content: content,
        customContent: customContent,
        bodyPadding: bodyPadding,
        customContentPadding: customContentPadding,
        contentIntlRichNameList: contentIntlRichNameList,
        contentIntlRichTextFun: contentIntlRichTextFun,
        showCloseIcon: showCloseIcon,
        clickMaskDismiss: clickMaskDismiss,
        backDismiss: backDismiss,
        onClose: onClose,
        actions: [
          getButtonByActionStyle(leftBtnStyleType, leftBtnTitle, onPressed: () {
            // 关闭弹框，如果有连续弹框需要关闭单个的话，使用tag
            SmartDialog.dismiss(status: SmartStatus.dialog);
            onLeftPressed?.call();
          }),
          getButtonByActionStyle(rightBtnStyleType, rightBtnTitle,
              onPressed: () {
            // 关闭弹框，如果有连续弹框需要关闭单个的话，使用tag
            SmartDialog.dismiss(status: SmartStatus.dialog);
            onRightPressed?.call();
          })
        ]);
  }

  /// 竖向两个按钮的弹框
  /// (按钮默认第一个按钮主色背景，第二个按钮主色边框)
  static void showVerticalTwoBtnDialog(
    BuildContext context, {
    required String btn1Title,
    required String btn2Title,
    Widget? headIcon,
    String? title,
    String? content,
    Widget? customContent,
    EdgeInsets bodyPadding = const EdgeInsets.fromLTRB(24, 32, 24, 24),
    EdgeInsets? customContentPadding,
    bool? showCloseIcon,
    bool? clickMaskDismiss,
    bool? backDismiss,
    VoidCallback? onClose,
    DialogActionStyleType btn1StyleType = DialogActionStyleType.mainFull,
    DialogActionStyleType btn2StyleType = DialogActionStyleType.mainOutline,
    VoidCallback? onBtn1Pressed,
    VoidCallback? onBtn2Pressed,
    // 如果内容是一段待翻译富文本的话，传下面的rich相关的两个参数,
    // contentIntlRichNameList:需要加粗的文案集合：['加粗1','加粗2'],传入的集合长度和下面方法的集合长度相同
    List<Object>? contentIntlRichNameList,
    // 带参数翻译文案的方法（加粗的部分需要使用返回的分隔符separator代替）：如：(separator)=>loc()!.remove_members_desc(separator, separator);
    String Function(String separator)? contentIntlRichTextFun,
  }) {
    showDialogWithBottomBtn(context,
        headIcon: headIcon,
        title: title,
        content: content,
        customContent: customContent,
        bodyPadding: bodyPadding,
        customContentPadding: customContentPadding,
        contentIntlRichNameList: contentIntlRichNameList,
        contentIntlRichTextFun: contentIntlRichTextFun,
        showCloseIcon: showCloseIcon,
        clickMaskDismiss: clickMaskDismiss,
        backDismiss: backDismiss,
        onClose: onClose,
        actionsDirection: Axis.vertical,
        actions: [
          getButtonByActionStyle(btn1StyleType, btn1Title, onPressed: () {
            // 关闭弹框，如果有连续弹框需要关闭单个的话，使用tag
            SmartDialog.dismiss(status: SmartStatus.dialog);
            onBtn1Pressed?.call();
          }),
          getButtonByActionStyle(btn2StyleType, btn2Title, onPressed: () {
            // 关闭弹框，如果有连续弹框需要关闭单个的话，使用tag
            SmartDialog.dismiss(status: SmartStatus.dialog);
            onBtn2Pressed?.call();
          })
        ]);
  }

  /// 竖向三个按钮的弹框
  /// (按钮默认第一个按钮主色背景，第二个按钮灰色背景，第三个按钮灰色背景)
  static void showVerticalThreeBtnDialog(
    BuildContext context, {
    required String btn1Title,
    required String btn2Title,
    required String btn3Title,
    Widget? headIcon,
    String? title,
    String? content,
    Widget? customContent,
    EdgeInsets bodyPadding = const EdgeInsets.fromLTRB(24, 32, 24, 24),
    EdgeInsets? customContentPadding,
    bool? showCloseIcon,
    bool? clickMaskDismiss,
    bool? backDismiss,
    VoidCallback? onClose,
    DialogActionStyleType btn1StyleType = DialogActionStyleType.mainFull,
    DialogActionStyleType btn2StyleType = DialogActionStyleType.grayFull,
    DialogActionStyleType btn3StyleType = DialogActionStyleType.grayFull,
    VoidCallback? onBtn1Pressed,
    VoidCallback? onBtn2Pressed,
    VoidCallback? onBtn3Pressed,
    // 如果内容是一段待翻译富文本的话，传下面的rich相关的两个参数,
    // contentIntlRichNameList:需要加粗的文案集合：['加粗1','加粗2'],传入的集合长度和下面方法的集合长度相同
    List<Object>? contentIntlRichNameList,
    // 带参数翻译文案的方法（加粗的部分需要使用返回的分隔符separator代替）：如：(separator)=>loc()!.remove_members_desc(separator, separator);
    String Function(String separator)? contentIntlRichTextFun,
  }) {
    showDialogWithBottomBtn(context,
        headIcon: headIcon,
        title: title,
        content: content,
        customContent: customContent,
        bodyPadding: bodyPadding,
        customContentPadding: customContentPadding,
        contentIntlRichNameList: contentIntlRichNameList,
        contentIntlRichTextFun: contentIntlRichTextFun,
        showCloseIcon: showCloseIcon,
        clickMaskDismiss: clickMaskDismiss,
        backDismiss: backDismiss,
        onClose: onClose,
        actionsDirection: Axis.vertical,
        actions: [
          getButtonByActionStyle(btn1StyleType, btn1Title, onPressed: () {
            // 关闭弹框，如果有连续弹框需要关闭单个的话，使用tag
            SmartDialog.dismiss(status: SmartStatus.dialog);
            onBtn1Pressed?.call();
          }),
          getButtonByActionStyle(btn2StyleType, btn2Title, onPressed: () {
            // 关闭弹框，如果有连续弹框需要关闭单个的话，使用tag
            SmartDialog.dismiss(status: SmartStatus.dialog);
            onBtn2Pressed?.call();
          }),
          getButtonByActionStyle(btn3StyleType, btn3Title, onPressed: () {
            // 关闭弹框，如果有连续弹框需要关闭单个的话，使用tag
            SmartDialog.dismiss(status: SmartStatus.dialog);
            onBtn3Pressed?.call();
          })
        ]);
  }

  /// 通用的弹出alert弹框（需要传入下方的操作按钮）
  static void showDialogWithBottomBtn(
    BuildContext context, {
    Widget? headIcon,
    String? title,
    String? content,
    Widget? customContent,
    EdgeInsets bodyPadding = const EdgeInsets.fromLTRB(24, 32, 24, 24),
    EdgeInsets? customContentPadding,
    bool? showCloseIcon,
    bool? clickMaskDismiss,
    bool? backDismiss,
    VoidCallback? onClose,
    List<Widget>? actions,
    Axis? actionsDirection,
    // 如果内容是一段待翻译富文本的话，传下面的rich相关的两个参数,
    // contentIntlRichNameList:需要加粗的文案集合：['加粗1','加粗2'],传入的集合长度和下面方法的集合长度相同
    List<Object>? contentIntlRichNameList,
    // 带参数翻译文案的方法（加粗的部分需要使用返回的分隔符separator代替）：如：(separator)=>loc()!.remove_members_desc(separator, separator);
    String Function(String separator)? contentIntlRichTextFun,
  }) {
    // 右上角的关闭按钮是否显示的逻辑：
    // 1:如果设置showCloseIcon属性则使用设置；
    // 2:没设置showCloseIcon属性时，判断是否有下方action按钮，没有则显示关闭按钮；
    // 3:没设置showCloseIcon属性并且下方有按钮，则判断是否设置headIcon，设置了则显示关闭按钮，没设置则不显示
    bool realShowCloseIcon = false;
    if (null != showCloseIcon) {
      realShowCloseIcon = showCloseIcon;
    } else if (null == actions || actions.isEmpty) {
      realShowCloseIcon = true;
    } else if (null == headIcon) {
      realShowCloseIcon = false;
    } else {
      realShowCloseIcon = true;
    }

    Widget customDialog = Stack(children: [
      Container(
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20)),
          margin: const EdgeInsets.symmetric(horizontal: 24),
          child: NewbLayoutBody(
              bodyPadding: bodyPadding,
              icon: headIcon,
              title: title,
              message: content,
              actionsDirection: actionsDirection ?? Axis.horizontal,
              actions: actions,
              customContentPadding: customContentPadding ??
                  EdgeInsets.only(
                      top: (null != customContent ||
                              null != contentIntlRichTextFun)
                          ? 16
                          : 32),
              content: customContent ??
                  (null != contentIntlRichTextFun &&
                          null != contentIntlRichNameList
                      ? getIntlRichListText(
                          contentIntlRichNameList, contentIntlRichTextFun)
                      : null))),
      Positioned(
          right: 24,
          top: 0,
          child: realShowCloseIcon
              ? GestureDetector(
                  onTap: () {
                    // 关闭弹框，如果有连续弹框需要关闭单个的话，使用tag
                    SmartDialog.dismiss(status: SmartStatus.dialog);
                    onClose?.call();
                  },
                  child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: RoundedIconButton(
                          icon: R.svg.asset.icon_close.assetName, size: 30)))
              : Container())
    ]);
    SmartDialog.show(
        clickMaskDismiss: clickMaskDismiss,
        backDismiss: backDismiss,
        builder: (_) => customDialog);
  }

  /// 带多个加粗文案列表的字符串转为富文本（待翻译的文案，中间某部分加粗）
  ///  -- 带参数的翻译转换为富文本
  /// intlRichTextFun：带参数的翻译方法（加粗的部分需要使用返回的分隔符separator代替）
  /// richName：翻译中需要加粗的文本
  static RichText getIntlRichListText(List<Object> richNameList,
      String Function(String separator) intlRichTextFun,
      {TextStyle? textStyle, TextStyle? richTextStyle}) {
    const String tempName = '2877e22b4aea02dc';
    // 获取所有的文本字符串（例如调用翻译传参的方法）
    String text = intlRichTextFun.call(tempName);
    // 字符分割后的字符串列表
    List<String> textSplit = text.split(tempName);
    if (textSplit.length < 2) {
      return RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
            style: textStyle ??
                TextStyle(
                    color: NewbUIKitThemeData.newbBaseTheme.text01,
                    fontSize: 16,
                    fontWeight: FontWeight.w400),
            children: [TextSpan(text: text)]),
      );
    } else {
      List<TextSpan> textChildren = [];
      for (int i = 0; i < textSplit.length; i++) {
        textChildren.add(TextSpan(text: textSplit[i]));
        if (richNameList.length > i) {
          textChildren.add(TextSpan(
              text: richNameList[i].toString(),
              style: richTextStyle ??
                  TextStyle(
                      color: NewbUIKitThemeData.newbBaseTheme.text00,
                      fontWeight: FontWeight.w600)));
        }
      }
      return RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
            style: textStyle ??
                TextStyle(
                    color: NewbUIKitThemeData.newbBaseTheme.text01,
                    fontSize: 16,
                    fontWeight: FontWeight.w400),
            children: textChildren),
      );
    }
  }

  /// 根据按钮的样式类型字段 获取按钮组件
  static Widget getButtonByActionStyle(
      DialogActionStyleType actionStyleType, String title,
      {VoidCallback? onPressed}) {
    switch (actionStyleType) {
      case DialogActionStyleType.mainFull: // 主背景色调
        return NewbGeneralButton(
            text: title,
            buttonStyle: NewbUIKitThemeData.primaryButtonTheme,
            onPressed: onPressed);
      case DialogActionStyleType.grayFull: // 灰色背景色调
        return NewbGeneralButton(
            text: title,
            buttonStyle: NewbUIKitThemeData.grayButtonTheme,
            onPressed: onPressed);
      case DialogActionStyleType.grayDangerFull: // 灰色背景色调-红色危险文字
        return NewbGeneralButton(
            text: title,
            buttonStyle: NewbUIKitThemeData.dangerButtonTheme,
            onPressed: onPressed);
      case DialogActionStyleType.mainOutline: // 主色调边框
        return NewbOutlinedButton(
            text: title,
            buttonStyle: NewbUIKitThemeData.outlinedButtonTheme,
            onPressed: onPressed);
      case DialogActionStyleType.grayOutline: // 灰色色调边框
        return NewbOutlinedButton(
            text: title,
            buttonStyle: NewbUIKitThemeData.grayOutlinedButtonTheme,
            onPressed: onPressed);
      case DialogActionStyleType.blackText: // 主色调文字（无边框无背景）
        return NewbGeneralButton(
            text: title,
            buttonStyle: NewbUIKitThemeData.blackTextButtonTheme,
            onPressed: onPressed);
      case DialogActionStyleType.dangerText: // 红色危险色调文字（无边框无背景）
        return NewbGeneralButton(
            text: title,
            buttonStyle: NewbUIKitThemeData.dangerTextButtonTheme,
            onPressed: onPressed);
    }
  }
}
