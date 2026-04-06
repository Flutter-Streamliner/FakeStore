import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource dataSource;

  AuthRepositoryImpl({required this.dataSource});

  @override
  Future<User> login(String email, String password) async {
    final model = await dataSource.login(email, password);
    return model.toEntity();
  }

  @override
  Future<void> logout() => dataSource.logout();
}
