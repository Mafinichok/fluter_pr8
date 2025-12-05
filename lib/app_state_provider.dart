import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';

class AppState {
  final UserModel user;
  final int nameChangeCount;

  const AppState({
    required this.user,
    required this.nameChangeCount,
  });

  AppState copyWith({
    UserModel? user,
    int? nameChangeCount,
  }) {
    return AppState(
      user: user ?? this.user,
      nameChangeCount: nameChangeCount ?? this.nameChangeCount,
    );
  }
}

class AppStateNotifier extends StateNotifier<AppState> {
  AppStateNotifier() : super(
      const AppState(
        user: UserModel(name: 'Гость'),
        nameChangeCount: 0,
      )
  );

  void updateUserName(String newName) {
    state = state.copyWith(
      user: state.user.copyWith(name: newName),
      nameChangeCount: state.nameChangeCount + 1,
    );
  }
}

final appStateProvider = StateNotifierProvider<AppStateNotifier, AppState>(
      (ref) => AppStateNotifier(),
);

final userProvider = Provider<UserModel>((ref) {
  return ref.watch(appStateProvider.select((state) => state.user));
});

final nameChangeCountProvider = Provider<int>((ref) {
  return ref.watch(appStateProvider.select((state) => state.nameChangeCount));
});