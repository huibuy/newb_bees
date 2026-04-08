# edit_alert

## 使用示例

![001](./imgs/001.png)

### 主要方法

```dart
Future<void> showEditAlert(
  context, {
  required String title,
  required String content,
  required String btnOk,
  TextStyle btnOkStyle = const TextStyle(
    color: Color(0xffFF0000),
    fontWeight: FontWeight.w600,
    fontSize: 17,
  ),
  required String btnCancel,
  TextStyle btnCancelStyle = const TextStyle(
    color: Color(0xff5F6DFF),
    fontWeight: FontWeight.w600,
    fontSize: 17,
  ),
  VoidCallback? onTapBtnOk,
  VoidCallback? onTapBtnCancle,
}) async {
  showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => EditAlertView(
            title: title,
            content: content,
            btnOk: btnOk,
            onTapBtnOk: onTapBtnOk,
            btnOkStyle: btnOkStyle,
            btnCancel: btnCancel,
            onTapBtnCancle: onTapBtnCancle,
            btnCancelStyle: btnCancelStyle,
          ));
}

```
