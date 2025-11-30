import 'package:azeoo_profile_app/core/shared/utils/msg.dart';
import 'package:azeoo_profile_app/features/profile/profile_cubit.dart';
import 'package:azeoo_profile_app/features/profile/profile_state.dart';
import 'package:azeoo_profile_app/features/profile/profile_view.dart';
import 'package:azeoo_profile_app/core/repositories/user_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    _loadSavedProfile();
  }

  Future<void> _loadSavedProfile() async {
    final repo = RepositoryProvider.of<UserRepository>(context);
    final savedId = await repo.readSavedUserId();
    if (savedId != null) {
      context.read<ProfileCubit>().load(savedId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state is ProfileInitial) {
          return  Center(child: Text(
              Msg.noProfilLoaded)); 
        }
        if (state is ProfileLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is ProfileLoaded) {
          return ProfileView(user: state.user);
        }
        if (state is ProfileError) {
          return Center(child: Text('Erreur: ${state.message}'));
        }
        return const SizedBox.shrink();
      },
    );
  }
}
