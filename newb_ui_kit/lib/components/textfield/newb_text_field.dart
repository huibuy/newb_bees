import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:newb_ui_kit/newb_ui_kit.dart';

import '../../r.g.dart';

///
/// @author YuanShuai
/// @created at 2022/12/1 5:48 下午
/// @desc: 输入框统一样式[长城1号]
///
// ignore: must_be_immutable
class NewbTextField extends StatefulWidget {
  NewbTextField(
      {this.text = "",
      this.inputFormatter,
      this.hintText = '',
      this.enabled = true,
      this.radius = 10,
      this.onFocus,
      this.maxLength = -1,
      this.autoFocus = false,
      this.errorText = "",
      this.showPasteOrClearButton = true,
      this.maxLines = 1,
      this.onChange,
      this.autocorrect = true,
      this.leadingIcon = '',
      this.leadingFunc,
      this.actions,
      this.actionsFunc,
      this.actionText,
      this.actionTextFunc,
      this.keyBoardType = TextInputType.text,
      this.sectionTitle,
      this.smartDashesType = SmartDashesType.disabled,
      this.smartQuotesType = SmartQuotesType.disabled,
      this.onlyShowPasteOrClearActionWhenFocus = true,
      this.height = 44,
      this.isCollapsed = true,
      this.leadingWidget,
      this.trailingWidget,
      this.textContentPadding,
      this.normalColor,
      Key? key})
      : super(key: key);

  ///输入文本
  final String text;

  ///输入格式统计
  final List<TextInputFormatter>? inputFormatter;

  ///输入键盘类型
  final TextInputType? keyBoardType;

  ///提示文本
  final String hintText;

  ///是否启用
  final bool enabled;

  ///最大长度
  final int maxLength;

  ///焦点变化
  final ValueChanged<bool>? onFocus;

  ///自动获取焦点
  final bool autoFocus;

  ///弧度
  final double radius;

  ///异常文案
  String errorText;

  ///输入回调
  final ValueChanged<String>? onChange;

  ///最大行数
  final int maxLines;

  ///是否展示粘贴/清除按钮  默认true
  final bool showPasteOrClearButton;

  ///自动校正
  final bool autocorrect;

  ///扩展图标
  List<String>? actions;

  ///粘贴/清除按钮是否在输入状态才显示，默认true
  final bool onlyShowPasteOrClearActionWhenFocus;

  ///扩展图标的点击事件
  ///return [index] 点击的icon下标
  Function? actionsFunc;

  ///右侧文字
  String? actionText;

  ///右侧文字点击事件
  Function? actionTextFunc;

  ///左侧icon
  String leadingIcon;

  ///左侧icon点击事件
  Function? leadingFunc;

  /// 左侧组件，设置后leadingIcon失效
  Widget? leadingWidget;

  /// 右侧组件, 设置后actions、actionText失效
  Widget? trailingWidget;

  ///输入框上标题
  String? sectionTitle;

  /// 智能标点, 默认Disable
  SmartDashesType? smartDashesType;

  /// 智能标点, 默认Disable
  SmartQuotesType? smartQuotesType;

  ///输入框高度，不包括标题，错误文案
  final double? height;

  /// 高度包裹 默认为true
  bool isCollapsed;

  /// 文案Padding（不包含leadingWidget、trailingWidget）
  EdgeInsetsGeometry? textContentPadding;

  /// 正常状态下背景颜色
  Color? normalColor;

  @override
  State<NewbTextField> createState() => _NewbTextFieldState();
}

class _NewbTextFieldState extends State<NewbTextField> {
  final TextEditingController _textController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _hasFocus = false;

  refreshText(String text) {
    setState(() {
      _textController.text = text;
    });
  }

  @override
  void initState() {
    super.initState();
    _textController.text = widget.text;
    _focusNode.addListener(() {
      setState(() {
        _hasFocus = _focusNode.hasFocus;
      });
      widget.onFocus != null ? widget.onFocus!(_focusNode.hasFocus) : null;
    });
    if (widget.autoFocus) {
      _focusNode.requestFocus();
    }
  }

  @override
  void dispose() {
    super.dispose();
    _textController.dispose();
    _focusNode.removeListener(() {});
    _focusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Visibility(
          visible: (widget.sectionTitle ?? "").isNotEmpty,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(2, 0, 0, 8),
              child: Text(
                widget.sectionTitle ?? "",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: NewbUIKitThemeData.newbBaseTheme.text00,
                ),
              ),
            ),
          ),
        ),
        Container(
          height: widget.height,
          padding: EdgeInsets.zero,
          decoration: BoxDecoration(
            color: widget.enabled
                ? (widget.normalColor ?? Colors.white)
                : const Color(0xFFF4F6F9),
            borderRadius: BorderRadius.circular(widget.radius),
            border: Border.all(
              width: 1,
              color: widget.errorText.isNotEmpty
                  ? const Color(0xFFDC352C)
                  : (_hasFocus
                      ? NewbUIKitThemeData.newbBaseTheme.primary00!
                      : const Color(0xFFDCE3EE)),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Visibility(
                visible: widget.leadingWidget != null ||
                    widget.leadingIcon.isNotEmpty,
                child: widget.leadingWidget ??
                    GestureDetector(
                      onTap: () {
                        widget.enabled ? widget.leadingFunc?.call() : null;
                      },
                      child: Container(
                        padding: const EdgeInsets.only(left: 12),
                        child: SvgPicture.asset(
                          widget.leadingIcon,
                          package: R.package,
                          color: widget.enabled
                              ? NewbUIKitThemeData.newbBaseTheme.text00
                              : const Color(0xFFADADAD),
                        ),
                      ),
                    ),
              ),
              Expanded(
                child: RepaintBoundary(
                  child: TextField(
                    style: TextStyle(
                      fontSize: 16,
                      color: widget.enabled
                          ? NewbUIKitThemeData.newbBaseTheme.text00
                          : const Color(0xFFADADAD),
                    ),
                    inputFormatters: widget.inputFormatter,
                    keyboardType: widget.keyBoardType,
                    enabled: widget.enabled,
                    autocorrect: widget.autocorrect,
                    focusNode: _focusNode,
                    onChanged: (value) => _onChangeAction(value),
                    controller: _textController,
                    maxLines: widget.maxLines,
                    maxLength: widget.maxLength > 0 ? widget.maxLength : null,
                    smartDashesType: widget.smartDashesType, // 智能标点
                    smartQuotesType: widget.smartQuotesType, // 智能标点
                    decoration: InputDecoration(
                      counterText: '',
                      isCollapsed: widget.isCollapsed,
                      contentPadding: widget.textContentPadding ??
                          const EdgeInsets.only(left: 12, top: 10, bottom: 10),
                      hintText: widget.hintText,
                      hintStyle: const TextStyle(
                        color: Color(0xFFADADAD),
                        fontSize: 16,
                        height: 1,
                        textBaseline: TextBaseline.alphabetic, //用于提示文字对齐
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              Visibility(
                visible: _pasteOrClearVisible(),
                child: LinkStateButton(
                  highlightChild: SvgPicture.asset(
                    _textController.text.isNotEmpty
                        ? R.svg.asset.icon_input_clear.assetName
                        : R.svg.asset.icon_input_paste.assetName,
                    package: R.package,
                  ),
                  onPressed: () async {
                    if (_textController.text.isEmpty) {
                      final data =
                          await Clipboard.getData(Clipboard.kTextPlain);
                      debugPrint('Clipboard data: ${data?.text}');
                      if (data == null ||
                          data.text == null ||
                          data.text!.isEmpty) {
                        return;
                      }
                      if (data.text!.isNotEmpty) {
                        setState(() {
                          _textController.text = data.text ?? "";
                        });
                        if (widget.onChange != null) {
                          widget.onChange!(_textController.text);
                        }
                      }
                    } else {
                      setState(() {
                        _textController.clear();
                      });
                      if (widget.onChange != null) {
                        widget.onChange!(_textController.text);
                      }
                    }
                  },
                  child: SvgPicture.asset(
                    _textController.text.isNotEmpty
                        ? R.svg.asset.icon_input_clear.assetName
                        : R.svg.asset.icon_input_paste.assetName,
                    package: R.package,
                  ),
                ),
              ),
              Visibility(
                visible: widget.trailingWidget != null ||
                    (widget.actions ?? []).isNotEmpty,
                child: SizedBox(
                  height: widget.height,
                  child: widget.trailingWidget ??
                      ListView.builder(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                widget.enabled
                                    ? widget.actionsFunc?.call(index)
                                    : null;
                              },
                              child: Row(
                                children: [
                                  Container(
                                      padding: const EdgeInsets.only(
                                          left: 12, right: 12),
                                      child: widget.actions != null
                                          ? SvgPicture.asset(
                                              widget.actions![index],
                                              package: R.package,
                                              color: widget.enabled
                                                  ? NewbUIKitThemeData
                                                      .newbBaseTheme.text00
                                                  : const Color(0xFFADADAD),
                                            )
                                          : Container()),
                                  Container(
                                    width: 1,
                                    height: 15,
                                    color: const Color(0xFFDCE3EE),
                                  )
                                ],
                              ),
                            );
                          },
                          itemCount: (widget.actions ?? []).length),
                ),
              ),
              Visibility(
                visible: widget.trailingWidget == null &&
                    (widget.actionText ?? '').isNotEmpty,
                child: GestureDetector(
                  onTap: () {
                    widget.enabled ? widget.actionTextFunc?.call() : null;
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12, right: 12),
                    child: Text(
                      widget.actionText ?? '',
                      style: TextStyle(
                        color: widget.enabled
                            ? NewbUIKitThemeData.newbBaseTheme.primary00
                            : const Color(0xFFCEB2FF),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Visibility(
          visible: widget.errorText.isNotEmpty,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                widget.errorText,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFFDC352C),
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.left,
              ),
            ),
          ),
        )
      ],
    );
  }

  // 输入内容改变
  _onChangeAction(value) {
    setState(() {
      widget.errorText = "";
    });
    if (widget.onChange != null) {
      widget.onChange!(value);
    }
  }

  _pasteOrClearVisible() {
    bool visible = widget.maxLines == 1 &&
        (widget.showPasteOrClearButton && (_textController.text.isNotEmpty));
    if (widget.onlyShowPasteOrClearActionWhenFocus && !_hasFocus) {
      visible = false;
    }
    return visible;
  }
}

class LinkStateButton extends StatefulWidget {
  const LinkStateButton({
    Key? key,
    this.onPressed,
    this.child,
    this.highlightChild,
    this.minWidth = 35,
    this.height,
  }) : super(key: key);
  final Function()? onPressed;
  final Widget? child;
  final Widget? highlightChild;
  final double? minWidth;
  final double? height;

  @override
  State<LinkStateButton> createState() => _LinkStateButtonState();
}

class _LinkStateButtonState extends State<LinkStateButton> {
  bool _isHighlight = false;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      padding: EdgeInsets.zero,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      minWidth: widget.minWidth,
      height: widget.height,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      onHighlightChanged: (value) {
        setState(() {
          _isHighlight = value;
        });
      },
      onPressed: widget.onPressed,
      child: _isHighlight ? widget.highlightChild : widget.child,
    );
  }
}
