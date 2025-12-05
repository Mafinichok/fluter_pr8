import 'models/user_model.dart';

class AppState {
  UserModel _user = const UserModel(name: 'Гость');

  UserModel get user => _user;

  AppState copyWith({UserModel? user}) {
    return AppState().._user = user ?? _user;
  }
}