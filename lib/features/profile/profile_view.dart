import 'package:azeoo_profile_app/core/shared/utils/msg.dart';
import 'package:azeoo_profile_app/features/profile/profile_cubit.dart';
import 'package:azeoo_profile_app/core/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileView extends StatelessWidget {
  final UserModel user;
  const ProfileView({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 48,
                backgroundImage:
                    user.avatarUrl != null && user.avatarUrl!.isNotEmpty
                        ? CachedNetworkImageProvider(user.avatarUrl!)
                            as ImageProvider
                        : null,
                child: user.avatarUrl == null || user.avatarUrl!.isEmpty
                    ? Text(
                        '${user.firstName[0].toUpperCase()}${user.lastName[0].toUpperCase()}',
                        style: const TextStyle(fontSize: 24),
                      )
                    : null,
              ),
              const SizedBox(height: 16),
              Text('${user.firstName} ${user.lastName}',
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('ID: ${user.id}'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  context
                      .read<ProfileCubit>()
                      .load(user.id, forceRefresh: true);
                },
                child: Text(Msg.refreshProfile),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
