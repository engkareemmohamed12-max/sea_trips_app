import '../../../../../core/exception/app_exception.dart';
import '../../../../../domain/entities/response/auth/user.dart';

abstract class RegisterState {}

class RegisterInitial extends RegisterState {}

class RegisterLoading extends RegisterState {}

class RegisterSuccess extends RegisterState {
  final AuthResponse user;

  RegisterSuccess(this.user);
}

class AuthErrorState extends RegisterState {
  final AppExceptions appExceptions;

  AuthErrorState({
    required this.appExceptions,
  });
}