// import 'package:dae/Features/Auth/Data/DataSource/Remote/auth_api.dart';
import 'package:dae/Features/Auth/Data/DataSource/Remote/mock_api_service.dart';
import 'package:dae/Features/Auth/Data/RepositoriesImpl/auth_repo_impl.dart';
import 'package:dae/Features/Auth/Domain/Repositories/auth_repo.dart';
import 'package:get_it/get_it.dart';

void setup() {
  // GetIt.I.registerSingleton<FirebaseAuthServices>(FirebaseAuthServices());
  GetIt.I.registerSingleton<MockAuthService>(MockAuthService());
  GetIt.I.registerSingleton<AuthRepo>(
    AuthRepoImpl(mockAuthService: GetIt.I<MockAuthService>()),
  );
}
