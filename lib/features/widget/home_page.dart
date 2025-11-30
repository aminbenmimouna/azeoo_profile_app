import 'package:azeoo_profile_app/core/shared/utils/app_style.dart';
import 'package:azeoo_profile_app/core/shared/utils/msg.dart';
import 'package:azeoo_profile_app/features/profile/profile_cubit.dart';
import 'package:azeoo_profile_app/core/repositories/user_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;
  final _inputController = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  Future<void> saveUserIdAndShowProfile() async {
    final text = _inputController.text.trim();
    if (text.isEmpty) {
      AppStyle.showSnackBar(context, Msg.requiredEnterUserId, Colors.red);
      return;
    }
    ;

    final id = int.tryParse(text);
    if (id == null) {
      AppStyle.showSnackBar(context, Msg.invalidUserID, Colors.red);

      return;
    }

    setState(() => _saving = true);
    final repo = RepositoryProvider.of<UserRepository>(context);
    await repo.saveUserId(id);

    try {
      context.read<ProfileCubit>().load(id);
      setState(() => index = 1);
      GoRouter.of(context).go('/profile');
      AppStyle.showSnackBar(context, Msg.profileLoaded, Colors.green);
    } catch (e) {
      AppStyle.showSnackBar(context, 'Erreur: $e', Colors.red);
    } finally {
      setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      children: [
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  Msg.enterUserID,
                  style: AppStyle.textStyles(Colors.black, 15, true),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _inputController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: '1',
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _saving ? null : saveUserIdAndShowProfile,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: _saving
                      ? const CircularProgressIndicator.adaptive()
                      : Text(
                          Msg.saveIdShowProfil,
                          style: AppStyle.textStyles(Colors.black, 12, true),
                        ),
                ),
              ],
            ),
          ),
        )
      ],
    ));
  }
}
