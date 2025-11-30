import 'package:azeoo_profile_app/core/api/api_service.dart';
import 'package:azeoo_profile_app/core/repositories/user_repository.dart';
import 'package:azeoo_profile_app/core/storage/local_storage.dart';
import 'package:azeoo_profile_app/features/profile/profile_cubit.dart';
import 'package:azeoo_profile_app/router/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final apiService = ApiService();
    final localStorage = LocalStorage();
    final userRepository =
        UserRepository(apiService: apiService, localStorage: localStorage);

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: userRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ProfileCubit(userRepository: userRepository),
          ),
        ],
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Azeoo App',
          routerConfig: AppRouter.router,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          ),
        ),
      ),
    );
  }
}
