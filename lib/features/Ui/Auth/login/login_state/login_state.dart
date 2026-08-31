
import '../../../../../core/exception/app_exception.dart';
import '../../../../../domain/entities/response/auth/user.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final AuthResponse user;

  LoginSuccess(this.user);
}

class AuthErrorState extends LoginState{
  AppExceptions appExceptions ;
  AuthErrorState({required this.appExceptions});
}