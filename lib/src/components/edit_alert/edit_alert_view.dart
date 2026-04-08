import 'package:flutter/material.dart';

class EditAlertView extends StatelessWidget {
  const EditAlertView({
    Key? key,
    required this.title,
    required this.content,
    required this.btnOk,
    this.btnOkStyle = const TextStyle(
      color: Color(0xffFF0000),
      fontWeight: FontWeight.w600,
      fontSize: 17,
    ),
    required this.btnCancel,
    this.btnCancelStyle = const TextStyle(
      color: Color(0xff5F6DFF),
      fontWeight: FontWeight.w600,
      fontSize: 17,
    ),
    this.onTapBtnOk,
    this.onTapBtnCancle,
  }) : super(key: key);

  final String title;
  final String content;
  final String btnOk;
  final TextStyle btnOkStyle;
  final TextStyle btnCancelStyle;
  final String btnCancel;
  final VoidCallback? onTapBtnOk;
  final VoidCallback? onTapBtnCancle;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 15),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 17,
          ),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
      ),
      titleTextStyle: const TextStyle(fontSize: 20, color: Colors.black),
      titlePadding: const EdgeInsets.only(
        top: 5,
        left: 20,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 0),
      backgroundColor: const Color(0xffF2F2F2).withOpacity(1),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding:
                const EdgeInsets.only(top: 0, bottom: 10, left: 36, right: 36),
            child: Text(
              content,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
                fontSize: 15,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Divider(
            height: 0.5,
            color: const Color(0xFF373537).withOpacity(0.05),
          ),
          Container(
            color: Colors.transparent,
            width: double.infinity,
            child: TextButton(
              child: Text(
                btnOk,
                style: btnOkStyle,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              onPressed: () {
                Navigator.of(context).pop();
                if (onTapBtnOk != null) {
                  onTapBtnOk!();
                }
              },
            ),
          ),
          Container(
            height: 1,
            color: const Color(0xff373537).withOpacity(0.05),
          ),
          Container(
            color: Colors.transparent,
            width: double.infinity,
            child: TextButton(
              child: Text(
                btnCancel,
                style: btnCancelStyle,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              onPressed: () {
                if (onTapBtnCancle != null) {
                  onTapBtnCancle!();
                }
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),
      elevation: 0,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(14))),
    );
  }
}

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
