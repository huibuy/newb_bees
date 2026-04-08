import 'package:example/views/button_demo.dart';
import 'package:example/views/modal_bottom_sheet_demo.dart';
import 'package:example/views/show_dialog_demo.dart';
import 'package:example/views/textfield_demo.dart';
import 'package:flutter/material.dart';
import 'package:newb_ui_kit/newb_ui_kit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Newb UIKit',
      theme: NewbUIKitThemeData.light,
      darkTheme: NewbUIKitThemeData.dark,
      navigatorObservers: [NewbLoading.observer],
      builder: NewbLoading.init(),
      home: const MyHomePage(title: 'Newb UIKit Example'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Show Message Toast'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () => NewbLoading.showToast('Toast message'),
          ),
          ListTile(
            title: const Text('Show Success Toast'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () {
              NewbLoading.showSuccess('Success');
              // NewbLoading.showError('Error');
            },
          ),
          ListTile(
            title: const Text('Show Loading'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () {
              NewbLoading.showLoading(clickBgDismiss: true);
            },
          ),
          ListTile(
            title: const Text('Modal Bottom Sheet Demo'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                  builder: ((context) => const ModalBottomSheetDemo())));
            },
          ),
          ListTile(
            title: const Text('Show Dialog Demo'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                  builder: ((context) => const ShowDialogDemo())));
            },
          ),
          ListTile(
            title: const Text('TextField Demo'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                  builder: ((context) => const TextFieldDemo())));
            },
          ),
          ListTile(
            title: const Text('Button Demo'),
            trailing: const Icon(Icons.keyboard_arrow_right),
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                  builder: ((context) => const ButtonDemo())));
            },
          ),
        ],
      ),
    );
  }
}
