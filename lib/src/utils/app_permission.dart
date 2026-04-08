import 'package:flutter/cupertino.dart';
import 'package:permission_handler/permission_handler.dart';

class AppPermission {
  /// 检查权限
  static void check(Permission permission,
      {String? errMsg,
      VoidCallback? onSuccess,
      VoidCallback? onFailed,
      VoidCallback? onOpenSetting}) async {
    PermissionStatus status = await permission.status;
    debugPrint('检测权限$status');
    if (status.isGranted || status.isLimited) {
      //权限通过
      onSuccess != null ? onSuccess() : null;
    } else if (status.isDenied) {
      //权限拒绝， 需要区分IOS和Android，二者不一样
      onFailed != null
          ? onFailed()
          : requestPermission(permission, onSuccess: onSuccess);
    } else if (status.isPermanentlyDenied) {
      //权限永久拒绝，且不在提示，需要进入设置界面，IOS和Android不同
      onOpenSetting != null ? onOpenSetting() : openAppSettings();
    } else if (status.isRestricted) {
      //活动限制（例如，设置了家长///控件，仅在iOS以上受支持。
      onOpenSetting != null ? onOpenSetting() : openAppSettings();
    } else {
      //第一次申请
      requestPermission(permission, onSuccess: onSuccess);
    }
  }

  /// 申请权限
  static void requestPermission(Permission permission,
      {VoidCallback? onSuccess}) async {
    //发起权限申请
    PermissionStatus status = await permission.request();
    // 返回权限申请的状态 status
    debugPrint('权限状态$status');
    if (status.isPermanentlyDenied) {
      openAppSettings();
    } else if (status.isGranted) {
      onSuccess != null ? onSuccess() : null;
    }
  }
}
