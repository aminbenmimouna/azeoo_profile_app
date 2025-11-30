import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/widget/home_page.dart';
import '../features/profile/profile_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/home',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          int currentIndex = 0;
          if (state.location.startsWith('/profile')) currentIndex = 1;

          return Scaffold(
            // appBar: AppBar(
            //     backgroundColor: const Color.fromARGB(255, 207, 214, 220),
            //     centerTitle: true,
            //     title: const Text('Azeoo App')),
            body: Column(
              children: [
                Expanded(
                    child: Container(
                  height: 100,
                  width: MediaQuery.of(context).size.width,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.indigo[900],
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/images/logo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                )),
                Expanded(flex: 3, child: child),
              ],
            ),
            bottomNavigationBar: NavigationBar(
              height: 50,
              indicatorColor: Colors.transparent,
              indicatorShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              backgroundColor: Colors.indigo[900],
              selectedIndex: currentIndex,
              onDestinationSelected: (i) {
                if (i == 0) context.go('/home');
                if (i == 1) context.go('/profile');
              },
              destinations: [
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: NavigationDestination(
                    selectedIcon: Icon(
                      Icons.home,
                      color: Colors.orange.shade400,
                      size: 40,
                    ),
                    icon: const Icon(
                      Icons.home,
                      color: Colors.white,
                      size: 40,
                    ),
                    label: '',
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: NavigationDestination(
                    selectedIcon: Icon(
                      Icons.person,
                      color: Colors.orange.shade400,
                      size: 40,
                    ),
                    icon: const Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 40,
                    ),
                    label: '',
                  ),
                ),
              ],
            ),
          );
        },
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomePage(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfilePage(),
          ),
        ],
      ),
    ],
  );
}
