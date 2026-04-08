import 'package:flutter/material.dart';
import 'package:lkr_themes/lkr_themes.dart';

class NewbOutlinedButton extends StatelessWidget {
  const NewbOutlinedButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.loading = false,
    this.buttonStyle,
    this.icon,
    this.height = 48,
    this.margin,
    this.padding = const EdgeInsets.symmetric(horizontal: 20),
    this.mainAxisSize = MainAxisSize.max,
    this.borderStyle = BorderStyle.solid,
  }) : super(key: key);

  final String text;
  final bool loading;
  final Widget? icon;
  final VoidCallback? onPressed;
  final LkrOutlinedButtonTheme? buttonStyle;
  final double height;
  final EdgeInsets? margin;
  final EdgeInsets padding;
  final MainAxisSize mainAxisSize;
  final BorderStyle borderStyle;

  @override
  Widget build(BuildContext context) {
    final lkrNormorlBtnTheme = buttonStyle ?? context.outlinedBtnTheme;
    return Container(
      width: mainAxisSize == MainAxisSize.max ? double.infinity : null,
      height: height,
      margin: margin,
      child: OutlinedButton(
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
          side: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.pressed)) {
              return BorderSide(
                width: 1.0,
                color: lkrNormorlBtnTheme.borderHighlight ??
                    lkrNormorlBtnTheme.textHighlight!,
                style: borderStyle,
              );
            }
            if (states.contains(MaterialState.disabled)) {
              return BorderSide(
                width: 1.0,
                color: lkrNormorlBtnTheme.borderDisabled ??
                    lkrNormorlBtnTheme.textDisabled!,
                style: borderStyle,
              );
            }
            if (states.contains(MaterialState.hovered)) {
              return BorderSide(
                width: 1.0,
                color: lkrNormorlBtnTheme.borderHover ??
                    lkrNormorlBtnTheme.textHover!,
                style: borderStyle,
              );
            }
            return BorderSide(
              width: 1.0,
              color: lkrNormorlBtnTheme.borderNormal ??
                  lkrNormorlBtnTheme.textNormal!,
              style: borderStyle,
            );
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
                children: [
                  if (icon != null)
                    Padding(
                        padding: const EdgeInsets.only(right: 8), child: icon!),
                  if (mainAxisSize == MainAxisSize.max)
                    Expanded(
                      child: Text(
                        text,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  if (mainAxisSize == MainAxisSize.min)
                    Text(
                      text,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
