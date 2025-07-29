// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../feature/auth/data/mock_auth_repository.dart' as _i686;
import '../../feature/auth/domain/entities/auth_repository.dart' as _i190;
import '../data/dio_container.dart' as _i227;
import '../data/main_app_config.dart' as _i654;
import '../domain/app_config.dart' as _i852;

const String _test = 'test';
const String _dev = 'dev';
const String _prod = 'prod';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i852.AppConfig>(
      () => _i654.TestAppConfig(),
      registerFor: {_test},
    );
    gh.factory<_i190.AuthRepository>(
      () => _i686.MockAuthRepository(),
      registerFor: {_test},
    );
    gh.singleton<_i227.DioContainer>(
      () => _i227.DioContainer(gh<_i852.AppConfig>()),
    );
    gh.singleton<_i852.AppConfig>(
      () => _i654.DevAppConfig(),
      registerFor: {_dev},
    );
    gh.singleton<_i852.AppConfig>(
      () => _i654.ProdAppConfig(),
      registerFor: {_prod},
    );
    return this;
  }
}
