// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pretty_dio_logger/pretty_dio_logger.dart' as _i528;

import '../../api/api_services.dart' as _i394;
import '../../api/data_sources/remote/auth/auth_remote_data_source_impl.dart'
    as _i989;
import '../../api/dio/get_it_module.dart' as _i814;
import '../../date/data_sources/remote/auth/auth_remote_data_source.dart'
    as _i895;
import '../../date/repository/auth/auth_repository_impl.dart' as _i641;
import '../../domain/repository/auth/auth_repository.dart' as _i912;
import '../../domain/use_cases/login_use_case.dart' as _i471;
import '../../domain/use_cases/register_use_case.dart' as _i479;
import '../../features/ui/auth/login/cubit/login_view_model.dart' as _i245;
import '../../features/ui/auth/register/cubit/register_view_model.dart'
    as _i873;
import '../../features/ui/pages/home_screen/cubit/home_screen_view_model.dart'
    as _i114;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final getItModule = _$GetItModule();
    gh.factory<_i114.HomeScreenViewModel>(() => _i114.HomeScreenViewModel());
    gh.singleton<_i361.BaseOptions>(() => getItModule.baseOptions);
    gh.singleton<_i528.PrettyDioLogger>(() => getItModule.prettyDioLogger);
    gh.singleton<_i394.ApiServices>(() => getItModule.apiServices);
    gh.singleton<_i361.Dio>(
      () => getItModule.provideDio(
        gh<_i361.BaseOptions>(),
        gh<_i528.PrettyDioLogger>(),
      ),
    );
    gh.factory<_i895.AuthRemoteDataSource>(
      () => _i989.AuthRemoteDataSourceImpl(gh<_i394.ApiServices>()),
    );
    gh.factory<_i912.AuthRepository>(
      () => _i641.AuthRepositoryImpl(gh<_i895.AuthRemoteDataSource>()),
    );
    gh.factory<_i471.LoginUseCase>(
      () => _i471.LoginUseCase(gh<_i912.AuthRepository>()),
    );
    gh.factory<_i479.RegisterUseCase>(
      () => _i479.RegisterUseCase(gh<_i912.AuthRepository>()),
    );
    gh.factory<_i873.RegisterViewModel>(
      () => _i873.RegisterViewModel(gh<_i479.RegisterUseCase>()),
    );
    gh.factory<_i245.LoginViewModel>(
      () => _i245.LoginViewModel(gh<_i471.LoginUseCase>()),
    );
    return this;
  }
}

class _$GetItModule extends _i814.GetItModule {}
