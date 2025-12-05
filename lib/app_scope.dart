import 'package:flutter/material.dart';
import 'app_state.dart';

class AppScope extends InheritedWidget {
  final AppState appState;

  const AppScope({
    super.key,
    required super.child,
    required this.appState,
  });

  @override
  bool updateShouldNotify(AppScope oldWidget) {
    return appState != oldWidget.appState;
  }
}