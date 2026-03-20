import 'package:injectable/injectable.dart';
import 'package:route_ecommerce/api/api_services.dart';
import 'package:route_ecommerce/api/mapper/auth/authResponse_mapper.dart';
import 'package:route_ecommerce/api/mapper/auth/register_request_mapper.dart';
import 'package:route_ecommerce/date/data_sources/remote/auth/auth_remote_data_source.dart';
import 'package:route_ecommerce/domain/entities/request/login/login_request.dart';
import 'package:route_ecommerce/domain/entities/request/register/register_request.dart';
import 'package:route_ecommerce/domain/entities/response/auth/auth_response.dart';

import '../../../mapper/auth/login_request_mappper.dart';
@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource{
  ApiServices _apiServices;
  AuthRemoteDataSourceImpl(this._apiServices);
  @override
  Future<AuthResponse> login(LoginRequest loginRequest) async {
    var authResponse = await _apiServices.login(loginRequest.toLoginRequestDto());
    return authResponse.toAuthResponse();
  }

  @override
  Future<AuthResponse> register(RegisterRequest registerRequest) async {
    var authResponse = await _apiServices.register(registerRequest.toRegisterRequestDto());
    return authResponse.toAuthResponse();
  }
  
}