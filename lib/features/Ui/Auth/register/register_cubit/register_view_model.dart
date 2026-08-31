import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/exception/app_exception.dart';
import '../../../../../domain/entities/request/auth/register/register_request.dart';
import '../../../../../domain/use_cases/register_use_case.dart';
import '../register_state/register_state.dart';

@injectable
class RegisterViewModel extends Cubit<RegisterState> {
  final RegisterUseCase _registerUseCase;

  RegisterViewModel(this._registerUseCase)
      : super(RegisterInitial());

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  }) async {
    emit(RegisterLoading());

    try {
      final request = RegisterRequest(
        name: name,
        email: email,
        password: password,
        rePassword: rePassword,
        phone: phone,
      );

      final response = await _registerUseCase.invoke(request);

      emit(RegisterSuccess(response));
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