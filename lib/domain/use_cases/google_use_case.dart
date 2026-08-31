import 'package:injectable/injectable.dart';

import '../entities/response/auth/user.dart';
import '../repositories/auth/auth_repository.dart';



@injectable
class GoogleLoginUseCase {
  final AuthRepository _authRepository;

  GoogleLoginUseCase(this._authRepository);

  Future<AuthResponse> call() {
    return _authRepository.googleLogin();
  }
}