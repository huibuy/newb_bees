import 'package:flutter/material.dart';
import 'package:newb_ui_kit/newb_ui_kit.dart';

class ButtonDemo extends StatelessWidget {
  const ButtonDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Button Demo'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle("1主要按钮"),
              NewbGeneralButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.primaryButtonTheme,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbGeneralButton(
                text: "General",
                loading: true,
                buttonStyle: NewbUIKitThemeData.primaryButtonTheme,
                mainAxisSize: MainAxisSize.min,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbGeneralButton(
                text: "Disabled",
                buttonStyle: NewbUIKitThemeData.primaryButtonTheme,
                mainAxisSize: MainAxisSize.min,
              ),
              _buildSectionTitle("2主要按钮+icon-少用"),
              NewbGeneralButton(
                text: "General+icon",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.primaryButtonTheme,
                icon: const Icon(Icons.ac_unit),
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbGeneralButton(
                text: "General+icon",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.primaryButtonTheme,
                icon: const Icon(Icons.ac_unit),
                loading: true,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbGeneralButton(
                text: "General+icon",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.primaryButtonTheme,
                icon: const Icon(Icons.ac_unit),
              ),
              _buildSectionTitle("3信息按钮-待定暂无用到 具体看情况"),
              NewbGeneralButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.infoButtonTheme,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbGeneralButton(
                text: "General",
                loading: true,
                buttonStyle: NewbUIKitThemeData.infoButtonTheme,
                mainAxisSize: MainAxisSize.min,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbGeneralButton(
                text: "Disabled",
                buttonStyle: NewbUIKitThemeData.infoButtonTheme,
                mainAxisSize: MainAxisSize.min,
              ),
              _buildSectionTitle("4常规按钮"),
              NewbGeneralButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.grayButtonTheme,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbGeneralButton(
                text: "General",
                loading: true,
                buttonStyle: NewbUIKitThemeData.grayButtonTheme,
                mainAxisSize: MainAxisSize.min,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbGeneralButton(
                text: "Disabled",
                buttonStyle: NewbUIKitThemeData.grayButtonTheme,
                mainAxisSize: MainAxisSize.min,
              ),
              _buildSectionTitle("5危险按钮"),
              NewbGeneralButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.dangerButtonTheme,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbGeneralButton(
                text: "General",
                loading: true,
                buttonStyle: NewbUIKitThemeData.dangerButtonTheme,
                mainAxisSize: MainAxisSize.min,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbGeneralButton(
                text: "Disabled",
                buttonStyle: NewbUIKitThemeData.dangerButtonTheme,
                mainAxisSize: MainAxisSize.min,
              ),
              _buildSectionTitle("6描边信息按钮-待定暂无用到 具体看情况"),
              NewbOutlinedButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbOutlinedButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
                loading: true,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              const NewbOutlinedButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
              ),
              _buildSectionTitle("7描边常规按钮"),
              NewbOutlinedButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.grayOutlinedButtonTheme,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbOutlinedButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.grayOutlinedButtonTheme,
                loading: true,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbOutlinedButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.grayOutlinedButtonTheme,
              ),
              _buildSectionTitle("8文字按钮"),
              NewbOutlinedButton(
                text: "Send Code",
                mainAxisSize: MainAxisSize.min,
                borderStyle: BorderStyle.none,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbOutlinedButton(
                text: "Send Code",
                mainAxisSize: MainAxisSize.min,
                borderStyle: BorderStyle.none,
                loading: true,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              const NewbOutlinedButton(
                text: "Send Code",
                mainAxisSize: MainAxisSize.min,
                borderStyle: BorderStyle.none,
              ),
              _buildSectionTitle("长文案效果：按钮高度不变，文字折行，超过左右间距20px后..."),
              NewbGeneralButton(
                text:
                    "Buttons example Buttons exampleButtsiiButtons example...",
                mainAxisSize: MainAxisSize.max,
                buttonStyle: NewbUIKitThemeData.primaryButtonTheme,
                onPressed: () {},
              ),
              _buildSectionTitle("按钮长度固定（自动撑满所在区域）文字大小自适应"),
              NewbGeneralButton(
                text: "General",
                mainAxisSize: MainAxisSize.max,
                buttonStyle: NewbUIKitThemeData.primaryButtonTheme,
                onPressed: () {},
              ),
              _buildSectionTitle("按钮大小"),
              NewbGeneralButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.primaryButtonTheme,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbGeneralButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.primaryButtonTheme,
                height: 40,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              NewbGeneralButton(
                text: "General",
                mainAxisSize: MainAxisSize.min,
                buttonStyle: NewbUIKitThemeData.primaryButtonTheme,
                height: 32,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
    );
  }
}
