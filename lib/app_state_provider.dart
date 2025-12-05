import 'package:flutter/widgets.dart';
import 'app_state.dart';
import 'models/user_model.dart';

class AppStateProvider extends StatefulWidget {
  final Widget child;

  const AppStateProvider({
    super.key,
    required this.child
  });

  @override
  State<AppStateProvider> createState() => _AppStateProviderState();

  static AppState of(BuildContext context) {
    final inherited = context.dependOnInheritedWidgetOfExactType<_AppStateInherited>();
    assert(inherited != null, 'AppStateProvider не найден в дереве виджетов');
    return inherited!.state;
  }

  static void updateUserName(BuildContext context, String newName) {
    final inherited = context.dependOnInheritedWidgetOfExactType<_AppStateInherited>();
    assert(inherited != null, 'AppStateProvider не найден в дереве виджетов');
    inherited!.updateUserName(newName);
  }
}

class _AppStateProviderState extends State<AppStateProvider> {
  late AppState _state;
  late UserModel _initialUser;

  @override
  void initState() {
    super.initState();
    _state = AppState();
    _initialUser = _state.user;
    print('initState: AppStateProvider инициализирован');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    print('didChangeDependencies: Зависимости изменились');
    _checkExternalDependencies();
  }

  void _checkExternalDependencies() {
  }

  void updateUserName(String newName) {
    if (newName.trim().isNotEmpty) {
      setState(() {
        _state = _state.copyWith(
            user: UserModel(name: newName.trim())
        );
      });
      print('Имя пользователя обновлено: $newName');
    }
  }

  @override
  void didUpdateWidget(AppStateProvider oldWidget) {
    super.didUpdateWidget(oldWidget);
    print('didUpdateWidget: Виджет обновлен');

    if (oldWidget.child != widget.child) {
    }
  }

  @override
  void dispose() {
    print('dispose: AppStateProvider удален');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _AppStateInherited(
      state: _state,
      updateUserName: updateUserName,
      child: widget.child,
    );
  }
}

class _AppStateInherited extends InheritedWidget {
  final AppState state;
  final Function(String) updateUserName;

  const _AppStateInherited({
    required super.child,
    required this.state,
    required this.updateUserName,
  });

  @override
  bool updateShouldNotify(_AppStateInherited oldWidget) {
    return state.user != oldWidget.state.user;
  }
}