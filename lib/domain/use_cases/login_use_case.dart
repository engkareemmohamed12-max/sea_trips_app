
import 'package:injectable/injectable.dart';

import '../entities/request/auth/login/login_request.dart';
import '../entities/response/auth/user.dart';
import '../repositories/auth/auth_repository.dart';

@injectable
class LoginUseCase {
  final AuthRepository _authRepository ;
  LoginUseCase(this._authRepository);

  Future<AuthResponse>invoke(LoginRequest loginRequest){
    return _authRepository.login(loginRequest);
  }
}