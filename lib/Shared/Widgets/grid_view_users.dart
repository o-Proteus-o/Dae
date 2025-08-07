import 'package:dae/Features/Users_role_men/Data/DataSource/Remote/api_sevice_fake.dart';
import 'package:dae/Features/Users_role_men/Data/Model/user_info/user_info.dart';
import 'package:dae/Shared/Widgets/user_info_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class GridViewUsers extends StatelessWidget {
  const GridViewUsers({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: FakeApiService().fakeUsersInfo(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<UserInfo> users = snapshot.data!;
          return AnimationLimiter(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: users.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                final user = users[index];
                return AnimationConfiguration.staggeredGrid(
                  position: index,
                  columnCount: 2,
                  child: ScaleAnimation(
                    child: FadeInAnimation(
                      child: UserInfoContainer(user: user),
                    ),
                  ),
                );
              },
            ),
          );
        } else if (snapshot.hasError) {
          return Center(child: Text("There Was An Error "));
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
