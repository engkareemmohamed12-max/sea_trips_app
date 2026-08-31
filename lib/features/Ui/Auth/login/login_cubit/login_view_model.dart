import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/exception/app_exception.dart';
import '../../../../../domain/entities/request/auth/login/login_request.dart';
import '../../../../../domain/use_cases/login_use_case.dart';
import '../login_state/login_state.dart';

@injectable
class LoginViewModel extends Cubit<LoginState> {
  final LoginUseCase _loginUseCase;

  LoginViewModel(this._loginUseCase) : super(LoginInitial());

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(LoginLoading());

    try {
      final request = LoginRequest(
        email: email,
        password: password,
      );

      final response = await _loginUseCase.invoke(request);

      emit(LoginSuccess(response));
    } catch (e) {
      if (e is AppExceptions) {
        emit(
          AuthErrorState(
            appExceptions: e,
          ),
        );
      } else {
        emit(
          AuthErrorState(
            appExceptions: UnexpectedException(
              message: e.toString(),
            ),
          ),
        );
      }
    }
  }
}