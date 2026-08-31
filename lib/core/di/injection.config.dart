// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:sea_trip_app/core/di/firebase_modules.dart' as _i225;
import 'package:sea_trip_app/data/data_sources/remote/auth/auth_remote_data_source.dart'
    as _i900;
import 'package:sea_trip_app/data/repositories/auth/auth_repository_impl.dart'
    as _i664;
import 'package:sea_trip_app/domain/repositories/auth/auth_repository.dart'
    as _i1031;
import 'package:sea_trip_app/domain/use_cases/google_use_case.dart' as _i355;
import 'package:sea_trip_app/domain/use_cases/login_use_case.dart' as _i6;
import 'package:sea_trip_app/domain/use_cases/register_use_case.dart' as _i124;
import 'package:sea_trip_app/features/Ui/Auth/google_login/google_cubit/google_login_view_model.dart'
    as _i329;
import 'package:sea_trip_app/features/Ui/Auth/login/login_cubit/login_view_model.dart'
    as _i817;
import 'package:sea_trip_app/features/Ui/Auth/register/register_cubit/register_view_model.dart'
    as _i450;
import 'package:sea_trip_app/firebase/data_source/auth/auth_remote_data_source_impl.dart'
    as _i55;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseModule = _$FirebaseModule();
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.firebaseAuth);
    gh.lazySingleton<_i974.FirebaseFirestore>(() => firebaseModule.firestore);
    gh.factory<_i900.AuthRemoteDataSource>(
      () => _i55.AuthRemoteDataSourceImpl(
        gh<_i59.FirebaseAuth>(),
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.factory<_i1031.AuthRepository>(
      () => _i664.AuthRepositoryImpl(gh<_i900.AuthRemoteDataSource>()),
    );
    gh.factory<_i355.GoogleLoginUseCase>(
      () => _i355.GoogleLoginUseCase(gh<_i1031.AuthRepository>()),
    );
    gh.factory<_i6.LoginUseCase>(
      () => _i6.LoginUseCase(gh<_i1031.AuthRepository>()),
    );
    gh.factory<_i124.RegisterUseCase>(
      () => _i124.RegisterUseCase(gh<_i1031.AuthRepository>()),
    );
    gh.factory<_i817.LoginViewModel>(
      () => _i817.LoginViewModel(gh<_i6.LoginUseCase>()),
    );
    gh.factory<_i450.RegisterViewModel>(
      () => _i450.RegisterViewModel(gh<_i124.RegisterUseCase>()),
    );
    gh.factory<_i329.GoogleLoginViewModel>(
      () => _i329.GoogleLoginViewModel(gh<_i355.GoogleLoginUseCase>()),
    );
    return this;
  }
}

class _$FirebaseModule extends _i225.FirebaseModule {}
