import 'package:flutter/material.dart';

extension ContextEx on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
