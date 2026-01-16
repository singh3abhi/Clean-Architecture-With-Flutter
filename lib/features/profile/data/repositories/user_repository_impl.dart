import 'package:flutter_clean_architecture/features/profile/data/datasources/user_remote_data_source.dart';
import 'package:flutter_clean_architecture/features/profile/domain/entities/user.dart';
import 'package:flutter_clean_architecture/features/profile/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remote;
  UserRepositoryImpl(this.remote);

  @override
  Future<User> getUser() async {
    final model = await remote.getUser();
    return model.toEntity();
  }
}
