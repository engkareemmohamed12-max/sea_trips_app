import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/exception/app_exception.dart';
import '../../../../../domain/use_cases/google_use_case.dart';
import '../google_state/google_login_state.dart';



@injectable
class GoogleLoginViewModel extends Cubit<GoogleLoginState> {
  final GoogleLoginUseCase _googleLoginUseCase;

  GoogleLoginViewModel(this._googleLoginUseCase)
      : super(GoogleLoginInitial());

  Future<void> googleLogin() async {
    emit(GoogleLoginLoading());

    try {
      final user = await _googleLoginUseCase();

      emit(GoogleLoginSuccess(user));
    } catch (e) {
      emit(
        GoogleLoginError(
          appExceptions: UnexpectedException(
            message: e.toString(),
          ),
        ),
      );
    }
  }
}