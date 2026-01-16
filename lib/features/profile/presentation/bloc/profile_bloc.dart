import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/profile/domain/usecases/get_user.dart';
import 'package:flutter_clean_architecture/features/profile/presentation/bloc/profile_event.dart';
import 'package:flutter_clean_architecture/features/profile/presentation/bloc/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetUser getUser;
  ProfileBloc(this.getUser) : super(ProfileInitial()) {
    on<LoadProfile>((event, emit) async {
      emit(ProfileLoading());
      try {
        final user = await getUser();
        emit(ProfileLoaded(user));
      } catch (_) {
        emit(ProfileError());
      }
    });
  }
}
