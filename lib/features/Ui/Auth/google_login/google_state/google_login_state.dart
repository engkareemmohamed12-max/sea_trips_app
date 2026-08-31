import '../../../../../core/exception/app_exception.dart';
import '../../../../../domain/entities/response/auth/user.dart';

abstract class GoogleLoginState {}

class GoogleLoginInitial extends GoogleLoginState {}

class GoogleLoginLoading extends GoogleLoginState {}

class GoogleLoginSuccess extends GoogleLoginState {
  final AuthResponse user;

  GoogleLoginSuccess(this.user);
}

class GoogleLoginError extends GoogleLoginState {
  final AppExceptions appExceptions;

  GoogleLoginError({
    required this.appExceptions,
  });
}