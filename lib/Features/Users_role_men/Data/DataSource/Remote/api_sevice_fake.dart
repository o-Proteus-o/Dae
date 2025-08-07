import 'package:dae/Core/Helpers/api.dart';
import 'package:dae/Features/Users_role_men/Data/Model/user_info/user_info.dart';

class FakeApiService {
  Future<List<UserInfo>> fakeUsersInfo() async {
    List<dynamic> users = await Api().get(
      "https://jsonplaceholder.typicode.com/users",
    );
    List<UserInfo> usersList = [];

    for (int i = 0; i < users.length; i++) {
      usersList.add(UserInfo.fromJson(users[i]));
    }

    return usersList;
  }
}
