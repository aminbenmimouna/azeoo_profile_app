import 'package:azeoo_profile_app/core/repositories/user_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final UserRepository userRepository;

  ProfileCubit({required this.userRepository}) : super(const ProfileInitial());

  Future<void> load(int userId, {bool forceRefresh = false}) async {
    emit(const ProfileLoading());
    try {
      final user = await userRepository.fetchUser(userId);
      emit(ProfileLoaded(user));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  void clear() => emit(const ProfileInitial());
}
