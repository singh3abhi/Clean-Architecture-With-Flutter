import 'package:flutter_clean_architecture/features/profile/data/models/user_model.dart';

class UserRemoteDataSource {
  Future<UserModel> getUser() async {
    await Future.delayed(Duration(seconds: 1));
    return UserModel(id: '1', name: 'Avi');
  }
}
