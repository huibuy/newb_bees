import 'package:flutter/material.dart';
import 'package:newb_bees/newb_bees.dart';

class InfoSheetDemo extends StatelessWidget {
  const InfoSheetDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('info_sheet测试'),
      ),
      body: Center(
          child: TextButton(
        child: const Text(
          '打开sheet',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.normal,
            fontSize: 14,
          ),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        onPressed: () {
          showHomeEditSheet(context);
        },
      )),
    );
  }
}

class SheetContentView extends StatelessWidget {
  const SheetContentView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NewbRowItem(
          title: "Edit",
          isShowLine: false,
          onTap: () {},
        ),
        NewbRowItem(
          title: "Delete",
          onTap: () {},
        ),
        NewbRowItem(
          title: "👌",
          onTap: () {},
        ),
      ],
    );
  }
}

void showHomeEditSheet(BuildContext context) {
  showNewbInfoSheet(
    context: context,
    enableDrag: false,
    cancleTitle: "取消",
    headerTitle: "测试下",
    cancleTitleStyle: const TextStyle(
      color: Color(0xff373537),
      fontWeight: FontWeight.w600,
      fontSize: 17,
    ),
    onTapCancle: () {
      Navigator.of(context).pop();
    },
    builder: (context) => const SheetContentView(),
  );
}
