import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:flutter_clean_architecture/features/profile/presentation/bloc/profile_event.dart';
import 'package:flutter_clean_architecture/features/profile/presentation/bloc/profile_state.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoading) {
                return CircularProgressIndicator();
              }
              if (state is ProfileLoaded) {
                return Text(state.user.name);
              }
              return ElevatedButton(
                onPressed: () {
                  context.read<ProfileBloc>().add(LoadProfile());
                },
                child: Text('Load Profile'),
              );
            },
          ),
        ],
      ),
    );
  }
}
