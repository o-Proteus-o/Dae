import 'package:crystal_navigation_bar/crystal_navigation_bar.dart';
import 'package:dae/Features/Users_role_men/Presentation/Student/Widgets/main_user_home.dart';
import 'package:dae/Shared/Widgets/user_follow_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:get/get.dart';

class FemaleNewStudentScreen extends StatefulWidget {
  const FemaleNewStudentScreen({super.key});

  @override
  State<FemaleNewStudentScreen> createState() => _FemaleNewStudentScreenState();
}

class _FemaleNewStudentScreenState extends State<FemaleNewStudentScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>?;
    final name = args?['name'] ?? 'طالب';

    final List<Widget> pages = [
      UserFollowList(name: name, usersName: "المعلمات"),
      MainUserHome(),
      Center(child: Text('صفحة أخرى')),
    ];

    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: CrystalNavigationBar(
          currentIndex: _selectedIndex,
          unselectedItemColor: Colors.white70,
          backgroundColor: Colors.black.withOpacity(0.1),
          outlineBorderColor: Colors.black,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          items: [
            CrystalNavigationBarItem(
              icon: IconlyBold.home,
              unselectedIcon: IconlyLight.home,
              selectedColor: Colors.black,
              unselectedColor: Colors.black,
              badge: Badge(
                label: Text("9+", style: TextStyle(color: Colors.white)),
              ),
            ),
            CrystalNavigationBarItem(
              icon: IconlyBold.heart,
              unselectedIcon: IconlyLight.heart,
              selectedColor: Colors.red,
              unselectedColor: Colors.black,
            ),
            CrystalNavigationBarItem(
              icon: IconlyBold.plus,
              unselectedIcon: IconlyLight.plus,
              selectedColor: Colors.white,
              unselectedColor: Colors.black,
            ),
            CrystalNavigationBarItem(
              icon: IconlyBold.user2,
              unselectedIcon: IconlyLight.user3,
              selectedColor: Colors.white,
              unselectedColor: Colors.black,
            ),
            CrystalNavigationBarItem(
              icon: IconlyBold.search,
              unselectedIcon: IconlyLight.search,
              selectedColor: Colors.white,
              unselectedColor: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
