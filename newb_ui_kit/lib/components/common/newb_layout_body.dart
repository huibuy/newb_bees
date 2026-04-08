import 'dart:math';

import 'package:flutter/material.dart';
import 'package:newb_ui_kit/newb_ui_kit.dart';

class NewbLayoutBody extends StatelessWidget {
  const NewbLayoutBody({
    Key? key,
    this.icon,
    this.title,
    this.message,
    this.content,
    this.bodyPadding,
    this.customContentPadding = const EdgeInsets.only(top: 32),
    this.actions,
    this.actionsDirection = Axis.horizontal,
    this.scrollController,
    this.hasHeaderButton = false,
  }) : super(key: key);

  /// 可选，icon 显示在顶部，固定大小80。
  final Widget? icon;

  /// 可选，title是大字体居中显示，位于可选 [icon] 的下面。
  final String? title;

  /// 可选，message是正常字体居中显示，位于可选 [title] 的下面。
  final String? message;

  /// 可选，显示在中间的自定义组件，位于可选 [message] 或 可选 [title] 的下面。
  final Widget? content;

  /// 可选边距，默认没有边距
  final EdgeInsets? bodyPadding;

  /// 自定义content边距，如果有 [icon] 或 [message] 则不应用
  /// 默认值 const EdgeInsets.only(top: 32)
  final EdgeInsets customContentPadding;

  /// 可选，actions通常是按钮组件集合，显示在底部
  final List<Widget>? actions;

  /// action组件的排列方向，当[actions]数量大于2，会忽略该参数自动竖排
  final Axis actionsDirection;

  final ScrollController? scrollController;

  final bool hasHeaderButton;

  @override
  Widget build(BuildContext context) {
    bool hasIcon = icon != null;
    bool hasTitle = title != null;
    bool hasContent = content != null;

    double paddingIconTop = hasIcon ? 16 : 0;
    double titleHorizontalSpacing = hasHeaderButton ? 58 : 40;
    if (bodyPadding != null) {
      titleHorizontalSpacing = max(
              titleHorizontalSpacing * 2 -
                  bodyPadding!.left -
                  bodyPadding!.right,
              0) /
          2;
    }

    final List<Widget> iconTitleContentGroup = [
      if (icon != null)
        SizedBox(
          height: 80,
          width: 80,
          child: icon,
        ),
      if (title != null)
        Padding(
          padding: EdgeInsets.only(
            top: paddingIconTop,
            left: titleHorizontalSpacing,
            right: titleHorizontalSpacing,
          ),
          child: DefaultTextStyle(
            style: TextStyle(
              color: NewbUIKitThemeData.newbBaseTheme.text00,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
            child: Text(title!),
          ),
        ),
      if (message != null)
        Padding(
          padding: EdgeInsets.only(top: hasTitle ? 8 : paddingIconTop),
          child: DefaultTextStyle(
            style: TextStyle(
              color: NewbUIKitThemeData.newbBaseTheme.text01,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
            child: Text(message!),
          ),
        ),
      if (hasContent)
        Builder(builder: (_) {
          if (hasIcon || message != null) return content!;
          return Padding(
            padding: customContentPadding,
            child: content!,
          );
        }),
    ];

    Widget? actionsGroup;

    List<Widget> actionButtons = actions ?? [];
    if (actionButtons.isNotEmpty) {
      const double spacing = 12;
      // action按钮多于2个时，强制竖排
      Axis direction =
          actionButtons.length > 2 ? Axis.vertical : actionsDirection;
      Widget actionWidget;
      switch (direction) {
        case Axis.horizontal:
          actionWidget = actionButtons.length == 1
              ? actionButtons.first
              : Row(
                  children: [
                    Expanded(child: actionButtons.first),
                    const SizedBox(
                      width: spacing,
                    ),
                    Expanded(child: actionButtons.last),
                  ],
                );
          break;
        case Axis.vertical:
          actionWidget = ListView.separated(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => actionButtons[index],
            separatorBuilder: (context, index) =>
                const SizedBox(height: spacing),
            itemCount: actionButtons.length,
          );
          break;
      }
      actionsGroup = Padding(
        padding: customContentPadding,
        child: actionWidget,
      );
    }

    return SingleChildScrollView(
      padding: bodyPadding,
      controller: scrollController,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ...iconTitleContentGroup,
          if (actionsGroup != null) actionsGroup
        ],
      ),
    );
  }
}
