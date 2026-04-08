# info_sheet

## 使用示例

![001](./imgs/001.png)
![002](./imgs/002.png)
![003](./imgs/003.png)
![004](./imgs/004.png)

### 主要方法

```dart
Future<T> showNewbInfoSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  String? headerTitle,
  String? cancleTitle,
  VoidCallback? onTapHeader,
  VoidCallback? onTapCancle,
  TextStyle cancleTitleStyle = const TextStyle(
    color: Color(0xff8D5FFF),
    fontWeight: FontWeight.w400,
    fontSize: 17,
  ),
  Widget? cancleView,
  double borderRadius = 13,
  bool enableDrag = true,
  bool isDismissible = true,
  Color? backgroundColor,
}) async {
  final result = await showCustomModalBottomSheet(
      context: context,
      builder: builder,
      enableDrag: enableDrag,
      isDismissible: isDismissible,
      containerWidget: (_, animation, child) => NewbInfoSheet(
            content: child,
            headerTitle: headerTitle,
            cancleTitle: cancleTitle,
            cancleTitleStyle: cancleTitleStyle,
            borderRadius: borderRadius,
            onTapHeader: onTapHeader,
            onTapCancle: onTapCancle,
            cancleView: cancleView,
          ),
      expand: false);

  return result;
}
```

参数介绍：

- builder:`body自定义内容视图`
- headerTitle:`header标题(如果不传就不显示header)`
- cancleTitle:`cancle视图的标题(如果传了cancleView该参数就不起作用了)`
- cancleView:`底部cancleView视图(如果不传就使用通用的cancleView)`
