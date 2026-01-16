import 'package:flutter_clean_architecture/features/profile/domain/entities/user.dart';
import 'package:flutter_clean_architecture/features/profile/domain/repositories/user_repository.dart';

class GetUser {
  final UserRepository repository;

  GetUser(this.repository);

  Future<User> call() {
    return repository.getUser();
  }
}
