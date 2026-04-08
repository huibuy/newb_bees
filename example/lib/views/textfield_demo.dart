import 'package:flutter/material.dart';
import 'package:newb_ui_kit/components/textfield/newb_text_field.dart';
import 'package:newb_ui_kit/r.g.dart';

class TextFieldDemo extends StatelessWidget {
  const TextFieldDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('TextField Demo'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle("单列 + 有填写内容 + Normal/Focused"),
              NewbTextField(
                text: "example",
                hintText: "example",
              ),
              _buildSectionTitle("单列 + 有填写内容 + Disabled"),
              NewbTextField(
                text: "example",
                hintText: "example",
                enabled: false,
              ),
              _buildSectionTitle("单列 + 无填写内容 + Normal/Focused"),
              NewbTextField(
                hintText: "example",
              ),
              _buildSectionTitle("单列 + 无填写内容 + Disabled"),
              NewbTextField(
                hintText: "example",
                enabled: false,
              ),
              _buildSectionTitle("单列 + 上方有标题 + Normal/Focused"),
              NewbTextField(
                text: "Lorem ipsum dolor sit",
                sectionTitle: "Server Name",
              ),
              _buildSectionTitle("单列 + 上方有标题 + Disabled"),
              NewbTextField(
                text: "Lorem ipsum dolor sit",
                sectionTitle: "Server Name",
                enabled: false,
              ),
              _buildSectionTitle("单列 + 右侧有按钮 + Normal/Focused"),
              NewbTextField(
                text: "example",
                hintText: "example",
                showPasteOrClearButton: false,
                actions: [R.svg.asset.icon_input_search.assetName],
                actionsFunc: (index) {},
              ),
              _buildSectionTitle("单列 + 右侧有按钮 + Disabled"),
              NewbTextField(
                text: "example",
                hintText: "example",
                actions: [R.svg.asset.icon_input_search.assetName],
                enabled: false,
              ),
              _buildSectionTitle("单列 + 左侧有按钮 + Normal/Focused"),
              NewbTextField(
                text: "example",
                hintText: "example",
                leadingIcon: R.svg.asset.icon_input_search.assetName,
              ),
              _buildSectionTitle("单列 + 左侧有按钮 + Disabled"),
              NewbTextField(
                text: "example",
                hintText: "example",
                leadingIcon: R.svg.asset.icon_input_search.assetName,
                enabled: false,
              ),
              _buildSectionTitle("单列 + 右侧多按钮 + Normal/Focused"),
              NewbTextField(
                text: "example",
                hintText: "example",
                actions: [
                  R.svg.asset.icon_input_copy.assetName,
                  R.svg.asset.icon_input_search.assetName
                ],
                actionsFunc: (index) {},
              ),
              _buildSectionTitle("单列 + 右侧多按钮 + Disabled"),
              NewbTextField(
                text: "example",
                hintText: "example",
                actions: [
                  R.svg.asset.icon_input_copy.assetName,
                  R.svg.asset.icon_input_search.assetName
                ],
                enabled: false,
              ),
              _buildSectionTitle("单列 + 文字按钮 + Normal/Focused"),
              NewbTextField(
                hintText: "Verify code",
                actionText: "Send Code",
              ),
              _buildSectionTitle("单列 + 文字按钮 + Disabled"),
              NewbTextField(
                hintText: "Verify code",
                actionText: "Send Code",
                enabled: false,
              ),
              _buildSectionTitle("多列 + 有填写内容 + Normal/Focused"),
              NewbTextField(
                maxLines: 2,
                height: 72,
                text:
                    "Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam. ",
                hintText: "example",
              ),
              _buildSectionTitle("多列 + 有填写内容 + Disabled"),
              NewbTextField(
                maxLines: 2,
                height: 72,
                text:
                    "Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam. ",
                hintText: "example",
                enabled: false,
              ),
              _buildSectionTitle("单列错误"),
              NewbTextField(
                text: "example",
                hintText: "example",
                errorText: "Please input",
              ),
              _buildSectionTitle("多列错误"),
              NewbTextField(
                text: "example",
                hintText: "example",
                errorText:
                    "Please input passenger's name or delete this field.Please input passenger's name or delete this.",
              ),
              _buildSectionTitle("InputNumber 计数器 + Normal/Focused"),
              NewbTextField(
                text: "example",
                hintText: "example",
                showPasteOrClearButton: false,
                trailingWidget: Row(
                  children: const [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      child: Icon(
                        Icons.add,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      child: Icon(
                        Icons.delete,
                      ),
                    ),
                    SizedBox(width: 10)
                  ],
                ),
              ),
              _buildSectionTitle("InputNumber 计数器 + Disabled"),
              NewbTextField(
                text: "example",
                hintText: "example",
                trailingWidget: Row(
                  children: const [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      child: Icon(
                        Icons.add,
                        color: Color(0xFFADADAD),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      child: Icon(
                        Icons.delete,
                        color: Color(0xFFADADAD),
                      ),
                    ),
                    SizedBox(width: 10)
                  ],
                ),
                enabled: false,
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
