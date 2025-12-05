import '../models/user_model.dart';

class UserService {
  UserModel _currentUser = UserModel(name: 'Гость');

  UserModel get currentUser => _currentUser;

  void updateUserName(String newName) {
    _currentUser = _currentUser.copyWith(name: newName);
  }
}