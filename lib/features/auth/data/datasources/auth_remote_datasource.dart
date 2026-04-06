import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/network/api_endpoints.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;
  final SharedPreferences prefs;

  AuthRemoteDataSourceImpl({required this.dio, required this.prefs});

  @override
  Future<UserModel> login(String email, String password) async {
    final loginResponse = await dio.post(
      ApiEndpoints.login,
      data: {'email': email, 'password': password},
    );

    final accessToken = loginResponse.data['access_token'] as String;
    final refreshToken = loginResponse.data['refresh_token'] as String;

    await prefs.setString('access_token', accessToken);
    await prefs.setString('refresh_token', refreshToken);

    final profileResponse = await dio.get(
      ApiEndpoints.profile,
      options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );

    return UserModel.fromJson(profileResponse.data as Map<String, dynamic>);
  }

  @override
  Future<void> logout() async {
    await prefs.remove('access_token');
    await prefs.remove('refresh_token');
  }
}
