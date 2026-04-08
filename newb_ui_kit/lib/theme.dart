import 'package:flutter/material.dart';
import 'package:lkr_themes/lkr_themes.dart';

class NewbUIKitThemeData {
  /// 白色文字主色调背景
  static LkrNormalButtonTheme get primaryButtonTheme => LkrNormalButtonTheme(
        normal: newbBaseTheme.primary00,
        highlight: newbBaseTheme.primary02,
        hover: const Color(0xffA880FF),
        disabled: const Color(0xffCEB2FF),
        textNormal: const Color(0xffFFFFFF),
        textHighlight: const Color(0xffFFFFFF),
        textHover: const Color(0xffFFFFFF),
        textDisabled: const Color(0xffFFFFFF),
        borderRadius: 10,
      );

  /// 主色调文字浅紫色背景
  static LkrNormalButtonTheme get infoButtonTheme => LkrNormalButtonTheme(
        normal: newbBaseTheme.primary06,
        highlight: newbBaseTheme.primary04,
        hover: newbBaseTheme.primary05,
        disabled: newbBaseTheme.primary06,
        textNormal: newbBaseTheme.primary00,
        textHighlight: newbBaseTheme.primary00,
        textHover: newbBaseTheme.primary00,
        textDisabled: const Color(0xFFA880FF),
        borderRadius: 10,
      );

  /// 黑色文字灰色背景
  static LkrNormalButtonTheme get grayButtonTheme => LkrNormalButtonTheme(
        normal: newbBaseTheme.bg03,
        highlight: newbBaseTheme.bg00,
        hover: newbBaseTheme.bg01,
        disabled: newbBaseTheme.bg03,
        textNormal: newbBaseTheme.text00,
        textHighlight: newbBaseTheme.text00,
        textHover: newbBaseTheme.text00,
        textDisabled: newbBaseTheme.text03,
        borderRadius: 10,
      );

  /// 红色文字灰色背景
  static LkrNormalButtonTheme get dangerButtonTheme => LkrNormalButtonTheme(
        normal: newbBaseTheme.bg03,
        highlight: newbBaseTheme.bg00,
        hover: newbBaseTheme.bg01,
        disabled: newbBaseTheme.bg03,
        textNormal: newbBaseTheme.danger,
        textHighlight: newbBaseTheme.danger,
        textHover: newbBaseTheme.danger,
        textDisabled: newbBaseTheme.danger?.withOpacity(0.35),
        borderRadius: 10,
      );

  /// 黑色文字无背景无边框
  static LkrNormalButtonTheme get blackTextButtonTheme => LkrNormalButtonTheme(
        normal: Colors.transparent,
        highlight: newbBaseTheme.bg00,
        hover: newbBaseTheme.bg01,
        disabled: newbBaseTheme.bg03,
        textNormal: newbBaseTheme.text00,
        textHighlight: newbBaseTheme.text00,
        textHover: newbBaseTheme.text00,
        textDisabled: newbBaseTheme.text03,
        borderRadius: 10,
      );

  /// 红色文字无背景无边框
  static LkrNormalButtonTheme get dangerTextButtonTheme => LkrNormalButtonTheme(
        normal: Colors.transparent,
        highlight: newbBaseTheme.bg00,
        hover: newbBaseTheme.bg01,
        disabled: newbBaseTheme.bg03,
        textNormal: newbBaseTheme.danger,
        textHighlight: newbBaseTheme.danger,
        textHover: newbBaseTheme.danger,
        textDisabled: newbBaseTheme.danger?.withOpacity(0.35),
        borderRadius: 10,
      );

  /// 主色调文字和边框
  static LkrOutlinedButtonTheme get outlinedButtonTheme =>
      const LkrOutlinedButtonTheme(
        normal: Color(0xffFFFFFF),
        highlight: Color(0xffC7A8FF),
        hover: Color(0xffEDE3FC),
        disabled: Color(0xffFFFFFF),
        textNormal: Color(0xff8757FF),
        textHighlight: Color(0xff794EE6),
        textHover: Color(0xffA880FF),
        textDisabled: Color(0xffCEB2FF),
        borderRadius: 10,
      );

  /// 黑色文字灰色边框
  static LkrOutlinedButtonTheme get grayOutlinedButtonTheme =>
      LkrOutlinedButtonTheme(
        normal: const Color(0xffFFFFFF),
        highlight: const Color(0xffBFCCE0),
        hover: const Color(0xffD9E2F2).withOpacity(0.65),
        disabled: const Color(0xffFFFFFF),
        textNormal: const Color(0xff141414),
        textHighlight: const Color(0xff141414),
        textHover: const Color(0xff141414),
        textDisabled: const Color(0xff141414).withOpacity(0.35),
        borderNormal: const Color(0xff141414).withOpacity(0.35),
        borderHighlight: const Color(0xff141414),
        borderHover: const Color(0xff141414).withOpacity(0.35),
        borderDisabled: const Color(0xff141414).withAlpha(35),
        borderRadius: 10,
      );

  static LkrOutlinedButtonTheme get dangerOutlinedButtonTheme =>
      LkrOutlinedButtonTheme(
        normal: const Color(0xffFFFFFF),
        highlight: const Color(0xffBFCCE0),
        hover: const Color(0xffD9E2F2).withOpacity(0.65),
        disabled: const Color(0xffFFFFFF),
        textNormal: newbBaseTheme.danger,
        textHighlight: newbBaseTheme.danger,
        textHover: newbBaseTheme.danger,
        textDisabled: newbBaseTheme.danger?.withOpacity(0.35),
        borderRadius: 10,
      );

  static LkrBaseColorTheme get newbBaseTheme => const LkrBaseColorTheme(
        primary00: Color(0xFF8757FF),
        info: Color(0xffFFD60A),
        success: Color(0xff28CA90),
        warning: Color(0xffFF8F00),
        danger: Color(0xffED372D),
        primary06: Color(0xffEDE3FC),
        primary05: Color(0xffDBC6FF),
        primary04: Color(0xffCEB2FF),
        primary03: Color(0xffA880FF),
        primary02: Color(0xff794EE6),
        primary01: Color(0xff6543B9),
        secondary: Color(0xffBFDE4A),
        text00: Color(0xff141414),
        text05: Color(0xffEBEBEB),
        text04: Color(0xffE8E8E8),
        text03: Color(0xffADADAD),
        text02: Color(0xff959595),
        text01: Color(0xff666666),
        bg00: Color(0xffBFCCE0),
        bg05: Color(0xffEDEDED),
        bg04: Color(0xffF4F6F9),
        bg03: Color(0xffF2F5F9),
        bg02: Color(0xffE2E8F1),
        bg01: Color(0xffDCE3EE),
      );

  static get light => ThemeData(
        appBarTheme: AppBarTheme(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: newbBaseTheme.primary00,
          foregroundColor: Colors.white,
        ),
        scaffoldBackgroundColor: NewbUIKitThemeData.newbBaseTheme.bg05,
        drawerTheme: DrawerThemeData(
            backgroundColor: NewbUIKitThemeData.newbBaseTheme.bg04!),
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: newbBaseTheme.primary00!,
          onPrimary: Colors.white,
          secondary: NewbUIKitThemeData.newbBaseTheme.secondary!,
          onSecondary: Colors.white,
          error: NewbUIKitThemeData.newbBaseTheme.danger!,
          onError: Colors.white,
          background: NewbUIKitThemeData.newbBaseTheme.bg00!,
          onBackground: Colors.black,
          surface: Colors.white,
          onSurface: Colors.black,
        ),
        cardTheme: const CardTheme(
          margin: EdgeInsets.zero,
        ),
        extensions: [
          NewbUIKitThemeData.primaryButtonTheme,
          NewbUIKitThemeData.grayButtonTheme,
          NewbUIKitThemeData.infoButtonTheme,
          NewbUIKitThemeData.dangerButtonTheme,
          NewbUIKitThemeData.outlinedButtonTheme,
          NewbUIKitThemeData.newbBaseTheme,
        ],
      );

  static get dark => ThemeData(
        appBarTheme: AppBarTheme(
          iconTheme: const IconThemeData(color: Colors.black),
          backgroundColor: newbBaseTheme.primary00,
          foregroundColor: Colors.black,
        ),
        scaffoldBackgroundColor: NewbUIKitThemeData.newbBaseTheme.bg05,
        drawerTheme: DrawerThemeData(
            backgroundColor: NewbUIKitThemeData.newbBaseTheme.bg04!),
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: newbBaseTheme.primary00!,
          onPrimary: Colors.black54,
          secondary: NewbUIKitThemeData.newbBaseTheme.secondary!,
          onSecondary: Colors.black54,
          error: NewbUIKitThemeData.newbBaseTheme.danger!,
          onError: Colors.black54,
          background: NewbUIKitThemeData.newbBaseTheme.bg05!,
          onBackground: Colors.black,
          surface: Colors.black54,
          onSurface: Colors.white,
        ),
        cardTheme: const CardTheme(
          margin: EdgeInsets.zero,
        ),
        extensions: [
          NewbUIKitThemeData.primaryButtonTheme,
          NewbUIKitThemeData.grayButtonTheme,
          NewbUIKitThemeData.dangerButtonTheme,
          NewbUIKitThemeData.outlinedButtonTheme,
          NewbUIKitThemeData.newbBaseTheme,
        ],
      );
}
