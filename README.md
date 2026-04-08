# newb_bees

## Pub

```yaml
dependencies:
  newb_bees:
    git:
      url: 'https://github.com/bestsolana/newb_bees.git'
      ref: 8aab959
```

## 简单介绍

### 1.扩展

#### iToast

> 简单封装，降低了对第三方库的耦合，方便替换三方库，加了回调事件

old

```dart
EasyLoading.showToast('toast');
```

new

```dart
'toast'.iToast();
//配置1秒显示
 "toast".iToast(second: 1);
//配置回调
 "toast".iToast(onDismiss: () {
      // 弹窗消失后回调
    });
```

### 2. app跳转

> 针对url_launcher 的扩展，可以默认加下设置等..

old

```dart
    if (await canLaunch('https://newb.bio/')) {
      await launch('https://newb.bio/');
    } else {
      'error'.iToast();
    }
```

new

```dart
"https://newb.bio/".launchApp();
```

### 3. 正则扩展

> 简化参数

old

```dart
 if (!Utils.checkEmailValid(url)) {
      
      return;
    }
```

new

```dart
if (!url.isValidEmail) {
      
      return;
    }
```

### 4. 其它

old

```dart
Text(TextOverflowUtil.toCharacterBreakStr('links'),)
```

new

```dart
Text('links'.breakStr,)
```

## utils工具

### 1. permission

eg:

```dart
   Permission permission = Permission.photos;
                    AppPermission.check(
                      permission,
                      onSuccess: () {
                        _pickImageAction();
                      },
                      onOpenSetting: () async {
                        // 提示用户打开权限
                        final result = await showOkAlertDialog(
                          context: context,
                          title: S.current.Photo_limit_tip,
                          okLabel: S.current.Enable_Photos_Access,
                        );
                        if (result == OkCancelResult.ok) {
                          openAppSettings();
                        }
                      },
                    );
```
