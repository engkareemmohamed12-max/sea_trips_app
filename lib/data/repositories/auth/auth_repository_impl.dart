import 'package:injectable/injectable.dart';

import '../../../domain/entities/request/auth/login/login_request.dart';
import '../../../domain/entities/request/auth/register/register_request.dart';
import '../../../domain/entities/response/auth/user.dart';
import '../../../domain/repositories/auth/auth_repository.dart';
import '../../data_sources/remote/auth/auth_remote_data_source.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _authRemoteDataSource;

  AuthRepositoryImpl(this._authRemoteDataSource);

  @override
  Future<AuthResponse> login(LoginRequest loginRequest) {
    return _authRemoteDataSource.login(loginRequest);
  }

  @override
  Future<AuthResponse> register(
      RegisterRequest registerRequest) {
    return _authRemoteDataSource.register(registerRequest);
  }

  @override
  Future<AuthResponse> googleLogin() {
    return _authRemoteDataSource.googleLogin();
  }

  @override
  Future<void> resetPassword(String email) {
    return _authRemoteDataSource.resetPassword(email);
  }
}