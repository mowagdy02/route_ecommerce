import 'package:route_ecommerce/domain/entities/request/register/register_request.dart';
import 'package:route_ecommerce/domain/entities/response/auth/auth_response.dart';

import '../../../domain/entities/request/login/login_request.dart';

abstract class AuthRepository {
  Future<AuthResponse> login(LoginRequest loginRequest);
  Future<AuthResponse> register(RegisterRequest registerRequest);

}