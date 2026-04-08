import 'package:flutter/services.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

extension StringToastEx on String {
  void iToast({VoidCallback? onDismiss, int second = 2}) async {
    SmartDialog.showToast(this,
        displayTime: Duration(milliseconds: second * 1000));
    if (onDismiss != null) {
      Future.delayed(const Duration(milliseconds: 2000), () {
        onDismiss();
      });
    } else {
      await Future.delayed(const Duration(milliseconds: 2000));
    }
  }

  Future<void> launchUrl() async {
    if (await canLaunch(this)) {
      await launch(this);
    } else {
      'access error'.iToast();
    }
  }

  Future<void> launchApp() async {
    final url = this;
    if (await canLaunch(url)) {
      await launch(this, forceSafariVC: false);
    } else {
      'access error'.iToast();
    }
  }

  void copy() {
    Clipboard.setData(ClipboardData(text: this));
  }
}

extension TextOverflowUtil on String {
  /// 将flutter系统默认的单词截断模式转换成字符截断模式
  /// 通过向文本中插入宽度为0的空格实现
  String get breakStr {
    var word = this;
    if (word.isEmpty) {
      return word;
    }
    String breakWord = '';
    for (var element in word.runes) {
      breakWord += String.fromCharCode(element);
      breakWord += '\u200B';
    }
    return breakWord;
  }
}

extension HttpExt on String {
  String get handleLink {
    var handleLink = this;
    // 如果没有http:// https://  mailto: 自动补上http://
    if (isNotEmpty &&
        !startsWith('https://') &&
        !startsWith('http://') &&
        !startsWith('mailto:')) {
      handleLink = 'http://' + this;
    }
    return handleLink;
  }
}
