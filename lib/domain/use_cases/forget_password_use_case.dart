
import '../repositories/auth/auth_repository.dart';

class ForgotPasswordUseCase {
  final AuthRepository _authRepository;

  ForgotPasswordUseCase(this._authRepository);

  Future<void> call(String email) {
    return _authRepository.resetPassword(email);
  }
}