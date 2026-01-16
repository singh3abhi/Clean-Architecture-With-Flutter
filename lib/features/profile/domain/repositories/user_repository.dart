import 'package:flutter_clean_architecture/features/profile/domain/entities/user.dart';

abstract class UserRepository {
  Future<User> getUser();
}
