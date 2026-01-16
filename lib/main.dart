import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/profile/data/datasources/user_remote_data_source.dart';
import 'package:flutter_clean_architecture/features/profile/data/repositories/user_repository_impl.dart';
import 'package:flutter_clean_architecture/features/profile/domain/usecases/get_user.dart';
import 'package:flutter_clean_architecture/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:flutter_clean_architecture/features/profile/presentation/pages/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BlocProvider(
        create: (context) {
          // For Scalable use GetIt for Dependency Injection
          final UserRemoteDataSource remoteDataSource = UserRemoteDataSource();
          final UserRepositoryImpl userRepositoryImpl = UserRepositoryImpl(
            remoteDataSource,
          );

          final GetUser getUser = GetUser(userRepositoryImpl);
          return ProfileBloc(getUser);
        },
        child: const ProfilePage(),
      ),
    );
  }
}
