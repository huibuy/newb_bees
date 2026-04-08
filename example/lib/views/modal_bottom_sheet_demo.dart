import 'package:flutter/material.dart';
import 'package:newb_ui_kit/components/bottom_sheet/newb_bottom_sheet_header.dart';
import 'package:newb_ui_kit/newb_ui_kit.dart';

class ModalBottomSheetDemo extends StatefulWidget {
  const ModalBottomSheetDemo({Key? key}) : super(key: key);

  @override
  State<ModalBottomSheetDemo> createState() => _ModalBottomSheetDemoState();
}

class _ModalBottomSheetDemoState extends State<ModalBottomSheetDemo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modal Bottom Sheet Examples'),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Icon + Title + Message + 多个按钮 + Header'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => showNewbCustomModalBottomSheet(
              context: context,
              icon: const Icon(
                Icons.access_alarm,
                size: 80,
                color: Colors.greenAccent,
              ),
              title: 'Title Here Title Here TitleeTitle Here Title Here ',
              message:
                  'Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. ',
              actions: [
                NewbBottomSheetAction(
                  title: 'Action-主要按钮',
                  isDefaultAction: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                NewbBottomSheetAction(
                  title: 'Action-信息按钮-较弱的主要按钮',
                  isDefaultAction: false,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                NewbBottomSheetAction(
                  title: 'Action-危险主要按钮-少用',
                  isDestructiveAction: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                NewbBottomSheetAction(
                  title: 'Action-描边信息次要按钮',
                  isDefaultAction: true,
                  actionButtonStyle: NewbBottomSheetActionButtonStyle.outlined,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
              headerStyle: NewbBottomSheetHeaderStyle.onlyRightClose,
              headerButtonStyle: NewbBottomSheetHeaderButtonStyle.outline,
            ),
          ),
          ListTile(
            title: const Text('Icon + Title + Message + 主色单按钮 + Header'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => showNewbCustomModalBottomSheet(
              context: context,
              icon: const Icon(
                Icons.access_alarm,
                size: 80,
                color: Colors.greenAccent,
              ),
              title: 'Title Here Title Here TitleeTitle Here Title Here ',
              message:
                  'Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. ',
              actions: [
                NewbBottomSheetAction(
                  title: 'Action-主要按钮',
                  isDefaultAction: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
              headerStyle: NewbBottomSheetHeaderStyle.leftCloseRightDone,
              headerButtonStyle: NewbBottomSheetHeaderButtonStyle.outline,
              onHeaderDone: () => Navigator.of(context).pop(),
            ),
          ),
          ListTile(
            title: const Text('Icon + title + message + 横向双按钮'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => showNewbDefaultModalBottomSheet(
              context: context,
              icon: const Icon(
                Icons.favorite,
                size: 80,
                color: Colors.pink,
              ),
              title:
                  'Title Here Title Here Title Here Title Here TitleTitle Here Title',
              message:
                  'Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. ',
              defaultAction: NewbBottomSheetAction(
                title: 'Action-主要按钮',
                isDefaultAction: true,
                onPressed: () => Navigator.of(context).pop(),
              ),
              otherAction: NewbBottomSheetAction(
                title: '信息按钮-较弱',
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
          ListTile(
            title: const Text('Title + 灰色单按钮'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => showNewbDefaultModalBottomSheet(
              context: context,
              title: 'this is title this is title this is title',
              otherAction: NewbBottomSheetAction(
                title: 'Retry',
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
          ListTile(
            title: const Text('Keyboard'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => showNewbCustomModalBottomSheet(
              context: context,
              title: 'Title Here Title Here  Title Here',
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Date',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: NewbUIKitThemeData.newbBaseTheme.text00,
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  NewbTextField(
                    text: 'Oct 01, 2022 -  Nov 01, 2022',
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    'Type',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: NewbUIKitThemeData.newbBaseTheme.text00,
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  NewbTextField(
                    hintText: 'Any type',
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    'Product',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: NewbUIKitThemeData.newbBaseTheme.text00,
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  NewbTextField(
                    hintText: 'Any product',
                  ),
                ],
              ),
              headerStyle: NewbBottomSheetHeaderStyle.leftCloseRightDone,
              headerButtonStyle: NewbBottomSheetHeaderButtonStyle.solid,
              onHeaderDone: () => Navigator.of(context).pop(),
            ),
          ),
          ListTile(
            title: const Text('自定义 Content + 横向双按钮'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => showNewbCustomModalBottomSheet(
              context: context,
              title: 'Title Here Title Here',
              actionsDirection: Axis.horizontal,
              actions: [
                NewbBottomSheetAction(
                  title: '信息按钮-较弱',
                  onPressed: () => Navigator.of(context).pop(),
                ),
                NewbBottomSheetAction(
                  title: 'Action-主要按钮',
                  isDefaultAction: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.access_alarm,
                    size: 100,
                    color: Colors.greenAccent,
                  ),
                  Text(
                    'Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. ',
                    style: TextStyle(
                      fontSize: 14,
                      color: NewbUIKitThemeData.newbBaseTheme.text01,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          ListTile(
            title: const Text('自定义 Content + 竖向双按钮'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => showNewbCustomModalBottomSheet(
              context: context,
              title: 'Title Here Title Here',
              actionsDirection: Axis.vertical,
              actions: [
                NewbBottomSheetAction(
                  title: 'Action-主要按钮',
                  isDefaultAction: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                NewbBottomSheetAction(
                  title: '信息按钮-较弱',
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.access_alarm,
                    size: 100,
                    color: Colors.greenAccent,
                  ),
                  Text(
                    'Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. ',
                    style: TextStyle(
                      fontSize: 14,
                      color: NewbUIKitThemeData.newbBaseTheme.text01,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          ListTile(
            title: const Text('Float Modal'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => showNewbFloatingModalBottomSheet(
              context: context,
              headerTitle: 'Title Here Title Here',
              message:
                  'Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. ',
              actions: [
                NewbBottomSheetAction(
                  title: 'Action-主要按钮',
                  isDefaultAction: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                NewbBottomSheetAction(
                  title: 'Action-描边信息次要按钮',
                  isDefaultAction: true,
                  actionButtonStyle: NewbBottomSheetActionButtonStyle.outlined,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
              actionsDirection: Axis.vertical,
              headerStyle: NewbBottomSheetHeaderStyle.onlyRightClose,
              headerButtonStyle: NewbBottomSheetHeaderButtonStyle.solid,
            ),
          ),
          ListTile(
            title: const Text('Float Action Sheet'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => showNewbFloatingActionSheet(
              context: context,
              actions: [
                NewbFloatingSheetAction(
                  title: 'Disable',
                  isDefaultAction: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                NewbFloatingSheetAction(
                  title: 'Preview',
                  onPressed: () => Navigator.of(context).pop(),
                ),
                NewbFloatingSheetAction(
                  title: 'Delete',
                  isDestructiveAction: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
              cancelAction: NewbFloatingSheetAction(
                title: 'Cancel',
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
          ListTile(
            title: const Text('动态高度'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => showNewbCustomModalBottomSheet(
              context: context,
              actionsDirection: Axis.vertical,
              actions: [
                NewbBottomSheetAction(
                  title: 'Action-主要按钮',
                  isDefaultAction: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                NewbBottomSheetAction(
                  title: '信息按钮-较弱',
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
              content: _DynamicHeightView(),
            ),
          ),
          ListTile(
            title: const Text('显示顶部默认指示样式和自定义内容'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => showNewbCustomModalBottomSheet(
              context: context,
              showTopControl: true,
              backgroundColor: const Color(0xFFF5F6FA),
              customContentPadding: const EdgeInsets.only(top: 10),
              content: SizedBox(
                height: MediaQuery.of(context).size.height - 134, // 指定固定高度
                child: ListView.separated(
                  itemBuilder: (context, index) => ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    tileColor: Colors.white,
                    title: const Text('Sue Caldwell Instagram Downloader'),
                    subtitle: const Text('5 minutes age'),
                  ),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemCount: 2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DynamicHeightView extends StatefulWidget {
  @override
  State<_DynamicHeightView> createState() => __DynamicHeightViewState();
}

class __DynamicHeightViewState extends State<_DynamicHeightView> {
  bool _isShow = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(
          Icons.favorite,
          size: 100,
          color: Colors.pinkAccent,
        ),
        Text(
          'Lorem ipsum dolor sit amet, alii aliquid repudiandae in nam, cum ad malis dicam nostro. ',
          style: TextStyle(
            fontSize: 14,
            color: NewbUIKitThemeData.newbBaseTheme.text01,
          ),
          textAlign: TextAlign.center,
        ),
        TextButton(
          onPressed: () {
            setState(() {
              _isShow = !_isShow;
            });
          },
          child: const Text('Toggle'),
        ),
        Visibility(
          visible: _isShow,
          child: Container(
            height: 180,
            color: Colors.pink,
          ),
        ),
      ],
    );
  }
}
