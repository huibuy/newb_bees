import 'package:flutter/material.dart';
import 'package:newb_ui_kit/components/bottom_sheet/newb_bottom_sheet.dart';
import 'package:newb_ui_kit/components/dialog/newb_dialog_utils.dart';

class ShowDialogDemo extends StatelessWidget {
  const ShowDialogDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Show Dialog Demo'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          ListTile(
            title: const Text('展示多行title'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => NewbDialogUtils.showDialogWithBottomBtn(context,
                title: '弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题',
                content: '弹框内容弹框内容弹框内容弹框内容弹框内容弹框内容弹框内容',
                actions: [
                  NewbBottomSheetAction(
                    title: 'Action-危险主要按钮-少用',
                    isDestructiveAction: true,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ]),
          ),
          ListTile(
            title: const Text('展示无按钮弹框'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => NewbDialogUtils.showNoBtnDialog(context,
                showCloseIcon: true,
                title: '弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题',
                content: '弹框内容弹框内容弹框内容弹框内容弹框内容弹框内容弹框内容'),
          ),
          ListTile(
            title: const Text('展示一个按钮弹框'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => NewbDialogUtils.showOneBtnDialog(context,
                title: '弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题',
                showCloseIcon: true,
                content: '弹框内容弹框内容弹框内容弹框内容弹框内容弹框内容弹框内容',
                btnTitle: '按钮文字'),
          ),
          ListTile(
            title: const Text('展示两个横向按钮弹框'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => NewbDialogUtils.showHorizontalTwoBtnDialog(context,
                title: '弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题弹框标题',
                content: '弹框内容弹框内容弹框内容弹框内容弹框内容弹框内容弹框内容',
                leftBtnTitle: '左边按钮文字',
                rightBtnTitle: '右边按钮文字'),
          ),
          ListTile(
            title: const Text('展示两个竖向按钮弹框'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => NewbDialogUtils.showVerticalTwoBtnDialog(context,
                title: '弹框标题',
                content: '弹框内容弹框内容弹框内容弹框内容弹框内容弹框内容弹框内容',
                btn2StyleType: DialogActionStyleType.dangerText,
                btn1Title: '上边按钮文字',
                btn2Title: '下边按钮文字'),
          ),
          ListTile(
            title: const Text('展示三个竖向按钮弹框'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => NewbDialogUtils.showVerticalThreeBtnDialog(context,
                title: '弹框标题',
                content: '弹框内容弹框内容弹框内容弹框内容弹框内容弹框内容弹框内容',
                btn1Title: '第一个按钮文字',
                btn2Title: '第二个按钮文字',
                btn3Title: '第三个按钮文字'),
          ),
        ],
      ),
    );
  }
}
