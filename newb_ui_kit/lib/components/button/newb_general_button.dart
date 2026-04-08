import 'package:flutter/material.dart';
import 'package:lkr_themes/lkr_themes.dart';

class NewbGeneralButton extends StatelessWidget {
  const NewbGeneralButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.buttonStyle,
    this.icon,
    this.loading = false,
    this.height = 48,
    this.margin,
    this.padding = const EdgeInsets.symmetric(horizontal: 20),
    this.mainAxisSize = MainAxisSize.max,
    this.rightWidget,
  }) : super(key: key);

  final String text;
  final Widget? icon;
  final bool loading;
  final MainAxisSize mainAxisSize;
  final LkrNormalButtonTheme? buttonStyle;
  final double height;
  final EdgeInsets? margin;
  final EdgeInsets padding;
  final VoidCallback? onPressed;
  final Widget? rightWidget;

  @override
  Widget build(BuildContext context) {
    final lkrNormorlBtnTheme = buttonStyle ?? context.normalBtnTheme;
    return Container(
      width: mainAxisSize == MainAxisSize.max ? double.infinity : null,
      height: height,
      margin: margin,
      child: TextButton(
        onPressed: onPressed,
        style: ButtonStyle(
          padding: MaterialStateProperty.all(
            padding,
          ),
          foregroundColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.pressed)) {
              return lkrNormorlBtnTheme.textHighlight;
            }
            if (states.contains(MaterialState.disabled)) {
              return lkrNormorlBtnTheme.textDisabled;
            }
            if (states.contains(MaterialState.hovered)) {
              return lkrNormorlBtnTheme.textHover;
            }
            return lkrNormorlBtnTheme.textNormal;
          }),
          backgroundColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.pressed)) {
              return lkrNormorlBtnTheme.highlight;
            }
            if (states.contains(MaterialState.disabled)) {
              return lkrNormorlBtnTheme.disabled;
            }
            if (states.contains(MaterialState.hovered)) {
              return lkrNormorlBtnTheme.hover;
            }
            return lkrNormorlBtnTheme.normal;
          }),
          shape: MaterialStateProperty.resolveWith<RoundedRectangleBorder>(
            (Set<MaterialState> states) {
              return RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(lkrNormorlBtnTheme.borderRadius!),
              );
            },
          ),
          elevation: MaterialStateProperty.all(0),
        ),
        child: loading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: lkrNormorlBtnTheme.textNormal,
                  strokeWidth: 2.5,
                ),
              )
            : Row(
                mainAxisSize: mainAxisSize,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null)
                    Padding(
                        padding: const EdgeInsets.only(right: 8), child: icon!),
                  if (mainAxisSize == MainAxisSize.max)
                    Flexible(
                      child: Text(
                        text,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  if (mainAxisSize == MainAxisSize.min)
                    Text(
                      text,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  rightWidget??Container()
                ],
              ),
      ),
    );
  }
}
