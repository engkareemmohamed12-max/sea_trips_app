
import 'package:injectable/injectable.dart';

import '../entities/request/auth/register/register_request.dart';
import '../entities/response/auth/user.dart';
import '../repositories/auth/auth_repository.dart';


@injectable
class RegisterUseCase {
  final AuthRepository _authRepository ;
  RegisterUseCase(this._authRepository);

  Future<AuthResponse>invoke(RegisterRequest registerRequest){
    return _authRepository.register(registerRequest);
  }
}