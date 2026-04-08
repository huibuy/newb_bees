# bottom_sheet

## 使用示例

![001](./imgs/001.jpeg)

### 主要方法

```dart
Future showModalBottomSheetView(
  BuildContext context, {
  bool enableDrag = true,
  bool expand = false,
  bool isDismissible = true,
  double spacingSpacing = 200,
  required Widget child,
  Widget? header, //如果设置了header 下面关于header的参数就失效了
  String? title,
  VoidCallback? onLeadingClick,
  VoidCallback? onTrailingClick,
  Widget? leading,
  Widget? trailing,
}) {
  return showMaterialModalBottomSheet(
    context: context,
    clipBehavior: Clip.antiAlias,
    backgroundColor: Colors.transparent,
    expand: expand,
    enableDrag: enableDrag,
    isDismissible: isDismissible,
    builder: (context) => ModalBottomSheet(
      child: child,
      header: header,
      spacingSpacing: spacingSpacing,
      enableDrag: enableDrag,
      title: title,
      leading: leading,
      trailing: trailing,
      onLeadingClick: onLeadingClick,
      onTrailingClick: onTrailingClick,
    ),
  );
}
```

参数介绍：

- spacingSpacing:`顶部预留空间如果超出内容是图就会滑动`
- header:`如果设置了header 下面关于header的参数就失效了`
- leading:`自定义左边header视图`
- trailing:`自定义右边header视图`
