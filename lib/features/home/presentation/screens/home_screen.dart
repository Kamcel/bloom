import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/widgets/app_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: AppNavBar(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go(Routes.homeScreen);
              break;
            case 1:
              context.go(Routes.myPregnancyScreen);
              break;
            case 2:
              context.go(Routes.learnScreen);
              break;
            case 3:
              context.go(Routes.profileScreen);
              break;
          }
        },
      ),
      body: Center(child: Text('I am the home oo')),
    );
  }
}
