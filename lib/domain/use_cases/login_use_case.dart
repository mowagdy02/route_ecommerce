import 'package:injectable/injectable.dart';
import 'package:route_ecommerce/domain/entities/request/login/login_request.dart';
import 'package:route_ecommerce/domain/entities/response/auth/auth_response.dart';
import 'package:route_ecommerce/domain/repository/auth/auth_repository.dart';
@injectable
class LoginUseCase {
  final AuthRepository _authRepository;
  LoginUseCase(this._authRepository);

  Future<AuthResponse> invoke(LoginRequest loginRequest){
    return _authRepository.login(loginRequest);
  }
}