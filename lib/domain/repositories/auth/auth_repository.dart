import 'package:sea_trip_app/domain/entities/response/auth/user.dart';

import '../../entities/request/auth/login/login_request.dart';
import '../../entities/request/auth/register/register_request.dart';

abstract class AuthRepository {

  Future<AuthResponse>login(LoginRequest loginRequest);

  Future<AuthResponse>register(RegisterRequest registerRequest);

  Future<AuthResponse> googleLogin();

  Future<void> resetPassword(String email);




}