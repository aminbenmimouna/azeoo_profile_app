import 'package:azeoo_profile_app/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void>  main()async {
  WidgetsFlutterBinding.ensureInitialized();
    await dotenv.load(fileName: "config/.env");

  runApp(const ProviderScope(child: SafeArea(child: MyApp())));
}


