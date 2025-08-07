import 'package:dae/Shared/Widgets/app_bar_widgets.dart';
import 'package:dae/Shared/Widgets/grid_view_users.dart';
import 'package:dae/Shared/Widgets/prayer_time_widget.dart';
import 'package:dae/Shared/Widgets/users_list_name.dart';
import 'package:flutter/material.dart';

class UserFollowList extends StatelessWidget {
  const UserFollowList({
    super.key,
    required this.name,
    required this.usersName,
  });
  final String usersName;
  final dynamic name;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/background2.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            AppBarWidgets(name: name),
            SizedBox(height: 20),
            PrayerTimesWidget(),
            SizedBox(height: 20),
            UsersListName(name: usersName),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(height: 500, child: GridViewUsers()),
            ),
          ],
        ),
      ),
    );
  }
}
