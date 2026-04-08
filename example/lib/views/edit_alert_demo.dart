import 'package:flutter/material.dart';
import 'package:newb_bees/newb_bees.dart';

class EditAlertDemo extends StatelessWidget {
  const EditAlertDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EditAlert测试'),
      ),
      body: Center(
          child: TextButton(
        child: const Text(
          '打开Alert',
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
          showEditAlert(
            context,
            title: "Discard Changes",
            content: "You will lose all your changes if discarded.",
            btnOk: "OK",
            btnCancel: "取消",
            onTapBtnOk: () {},
          );
        },
      )),
    );
  }
}
