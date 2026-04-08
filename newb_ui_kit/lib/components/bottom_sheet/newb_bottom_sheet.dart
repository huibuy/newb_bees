import 'package:flutter/material.dart';
import 'package:newb_ui_kit/components/bottom_sheet/newb_bottom_sheet_header.dart';
import 'package:newb_ui_kit/newb_ui_kit.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

/// 显示默认的底部模态弹窗
///
/// 可选icon, title, message，1-2个按钮，以及header
Future<T?> showNewbDefaultModalBottomSheet<T>({
  required BuildContext context,
  Widget? icon,
  String? title,
  String? message,
  NewbBottomSheetAction? defaultAction,
  NewbBottomSheetAction? otherAction,
  NewbBottomSheetHeaderStyle? headerStyle,
  VoidCallback? onHeaderClose,
  VoidCallback? onHeaderDone,
  bool useRootNavigator = false,
  bool isDismissible = true,
  bool enableDrag = true,
}) {
  return showNewbCustomModalBottomSheet(
    context: context,
    useRootNavigator: useRootNavigator,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    icon: icon,
    title: title,
    message: message,
    actions: [
      if (otherAction != null) otherAction,
      if (defaultAction != null) defaultAction,
    ],
    headerStyle: headerStyle,
    onHeaderClose: onHeaderClose,
    onHeaderDone: onHeaderDone,
    bodyPadding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
  );
}

/// 显示自定义内容的底部模态弹窗
///
/// 可选icon, title, message，自定义content组件，多个按钮，以及header
///
Future<T?> showNewbCustomModalBottomSheet<T>({
  required BuildContext context,
  Widget? icon,
  String? title,
  String? message,
  Widget? content,
  Color backgroundColor = Colors.white,
  ShapeBorder? shape = const RoundedRectangleBorder(
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(20),
      topRight: Radius.circular(20),
    ),
  ),
  List<NewbBottomSheetAction>? actions,
  Axis actionsDirection = Axis.horizontal,
  NewbBottomSheetHeaderStyle? headerStyle,
  NewbBottomSheetHeaderButtonStyle headerButtonStyle =
      NewbBottomSheetHeaderButtonStyle.outline,
  VoidCallback? onHeaderClose,
  VoidCallback? onHeaderDone,
  bool useRootNavigator = false,
  bool isDismissible = true,
  bool enableDrag = true,
  EdgeInsets bodyPadding = const EdgeInsets.fromLTRB(24, 24, 24, 16),
  EdgeInsets customContentPadding = const EdgeInsets.only(top: 32),

  /// 顶部指示控件
  Widget? topControl,

  /// 是否显示 [topControl]，若 [topControl] 为null，则显示默认控件
  bool showTopControl = false,
}) {
  return showBarModalBottomSheet(
    context: context,
    topControl: const SizedBox(),
    backgroundColor: backgroundColor,
    barrierColor: Colors.black.withOpacity(0.5),
    shape: shape,
    elevation: 0,
    useRootNavigator: useRootNavigator,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    bounce: true,
    duration: const Duration(milliseconds: 250),
    builder: (context) => SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Stack(
          children: [
            NewbLayoutBody(
              bodyPadding: bodyPadding,
              customContentPadding: customContentPadding,
              icon: icon,
              title: title,
              message: message,
              content: content,
              actions: actions,
              actionsDirection: actionsDirection,
              scrollController: ModalScrollController.of(context),
              hasHeaderButton: headerStyle != null,
            ),
            if (showTopControl)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: topControl ?? const DefaultTopControl(),
                ),
              ),
            if (headerStyle != null)
              Positioned(
                top: headerButtonStyle.verticalPadinng,
                left: headerButtonStyle.horizontalPadinng,
                right: headerButtonStyle.horizontalPadinng,
                child: NewbBottomSheetHeader(
                  style: headerStyle,
                  buttonStyle: headerButtonStyle,
                  onClose: onHeaderClose,
                  onDone: onHeaderDone,
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

/// 显示自定义内容的底部模态弹窗
Future<T?> showFullyCustomModalBottomSheet<T>({
  required BuildContext context,
  required Widget content,
  bool useRootNavigator = false,
  bool isDismissible = true,
  bool enableDrag = true,
  Color backgroundColor = Colors.white,
  ShapeBorder? shape = const RoundedRectangleBorder(
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(20),
      topRight: Radius.circular(20),
    ),
  ),
}) {
  return showMaterialModalBottomSheet(
    context: context,
    backgroundColor: backgroundColor,
    barrierColor: Colors.black.withOpacity(0.5),
    shape: shape,
    elevation: 0,
    useRootNavigator: useRootNavigator,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    bounce: true,
    duration: const Duration(milliseconds: 250),
    builder: (context) => SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: content,
      ),
    ),
  );
}

/// 显示浮动窗口
Future<T> showNewbFloatingModalBottomSheet<T>({
  required BuildContext context,
  String? headerTitle,
  String? message,
  Widget? content,
  List<NewbBottomSheetAction>? actions,
  Axis actionsDirection = Axis.vertical,
  NewbBottomSheetHeaderStyle? headerStyle =
      NewbBottomSheetHeaderStyle.leftCloseRightDone,
  NewbBottomSheetHeaderButtonStyle headerButtonStyle =
      NewbBottomSheetHeaderButtonStyle.solid,
  VoidCallback? onHeaderClose,
  VoidCallback? onHeaderDone,
  bool useRootNavigator = false,
  bool isDismissible = true,
  bool enableDrag = true,
  EdgeInsets contentPadding = const EdgeInsets.fromLTRB(24, 24, 24, 16),
  Color? backgroundColor,
}) async {
  final result = await showCustomModalBottomSheet(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (headerStyle != null)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                      headerButtonStyle.horizontalPadinng,
                      headerButtonStyle.verticalPadinng,
                      headerButtonStyle.horizontalPadinng,
                      8),
                  child: NewbBottomSheetHeader(
                    title: headerTitle,
                    style: headerStyle,
                    buttonStyle: headerButtonStyle,
                    onClose: onHeaderClose,
                    onDone: onHeaderDone,
                  ),
                ),
              NewbLayoutBody(
                bodyPadding: contentPadding,
                message: message,
                content: content,
                actions: actions,
                actionsDirection: actionsDirection,
              ),
            ],
          ),
      containerWidget: (_, animation, child) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Material(
                color: Colors.white,
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(20),
                child: child,
              ),
            ),
          ),
      expand: false);

  return result;
}

Future<T> showNewbFloatingActionSheet<T>({
  required BuildContext context,
  required List<NewbFloatingSheetAction> actions,
  NewbFloatingSheetAction? cancelAction,
}) async {
  final result = await showCustomModalBottomSheet(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) =>
                    SizedBox(height: 56, child: actions[index]),
                separatorBuilder: (context, index) => const Divider(
                  height: 0.5,
                  color: Color(0xFFD9E2F2),
                ),
                itemCount: actions.length,
              ),
            ),
            if (cancelAction != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: SizedBox(height: 56, child: cancelAction),
                ),
              ),
          ],
        );
      },
      containerWidget: (_, animation, child) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Material(
                color: Colors.transparent,
                child: child,
              ),
            ),
          ),
      expand: false);

  return result;
}

enum NewbBottomSheetActionButtonStyle {
  soild,
  outlined,
  flat,
}

class NewbBottomSheetAction extends StatelessWidget {
  const NewbBottomSheetAction({
    Key? key,
    required this.title,
    this.onPressed,
    this.isDefaultAction = false,
    this.isDestructiveAction = false,
    this.actionButtonStyle = NewbBottomSheetActionButtonStyle.soild,
  }) : super(key: key);

  final String title;
  final VoidCallback? onPressed;

  /// 是否为推荐行为
  ///
  /// 默认为false，使用规范中灰底黑字按钮样式。设置为true，使用主色背景白字样式。
  final bool isDefaultAction;

  /// 是否为销毁行为
  ///
  /// 默认为false。设置为true，使用规范中灰底红字样式。
  final bool isDestructiveAction;

  final NewbBottomSheetActionButtonStyle actionButtonStyle;

  @override
  Widget build(BuildContext context) {
    switch (actionButtonStyle) {
      case NewbBottomSheetActionButtonStyle.soild:
        final buttonStyle = isDestructiveAction
            ? NewbUIKitThemeData.dangerButtonTheme
            : (isDefaultAction
                ? NewbUIKitThemeData.primaryButtonTheme
                : NewbUIKitThemeData.grayButtonTheme);
        return NewbGeneralButton(
          onPressed: onPressed,
          text: title,
          buttonStyle: buttonStyle,
        );
      case NewbBottomSheetActionButtonStyle.outlined:
        final buttonStyle = isDestructiveAction
            ? NewbUIKitThemeData.dangerOutlinedButtonTheme
            : (isDefaultAction
                ? NewbUIKitThemeData.outlinedButtonTheme
                : NewbUIKitThemeData.grayOutlinedButtonTheme);
        return NewbOutlinedButton(
          onPressed: onPressed,
          text: title,
          buttonStyle: buttonStyle,
        );
      case NewbBottomSheetActionButtonStyle.flat:
        return Material(
          child: InkWell(
            onTap: onPressed,
            child: Ink(
              child: Center(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        isDefaultAction ? FontWeight.w600 : FontWeight.w400,
                    color: isDestructiveAction
                        ? NewbUIKitThemeData.newbBaseTheme.danger
                        : NewbUIKitThemeData.newbBaseTheme.text00,
                  ),
                ),
              ),
            ),
          ),
        );
    }
  }
}

class NewbFloatingSheetAction extends StatelessWidget {
  const NewbFloatingSheetAction({
    Key? key,
    required this.title,
    this.onPressed,
    this.isDefaultAction = false,
    this.isDestructiveAction = false,
  }) : super(key: key);

  final String title;
  final VoidCallback? onPressed;

  /// 是否为推荐行为
  ///
  /// 默认为false，使用规范中灰底黑字按钮样式。设置为true，使用主色背景白字样式。
  final bool isDefaultAction;

  /// 是否为销毁行为
  ///
  /// 默认为false。设置为true，使用规范中灰底红字样式。
  final bool isDestructiveAction;

  @override
  Widget build(BuildContext context) {
    return NewbBottomSheetAction(
      title: title,
      onPressed: onPressed,
      isDefaultAction: isDefaultAction,
      isDestructiveAction: isDestructiveAction,
      actionButtonStyle: NewbBottomSheetActionButtonStyle.flat,
    );
  }
}

class DefaultTopControl extends StatelessWidget {
  const DefaultTopControl({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Container(
        width: 35,
        height: 4,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: const Color(0xFFD0D0D0),
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }
}
