import 'package:injectable/injectable.dart';
import 'package:route_ecommerce/domain/entities/request/register/register_request.dart';
import 'package:route_ecommerce/domain/entities/response/auth/auth_response.dart';
import 'package:route_ecommerce/domain/repository/auth/auth_repository.dart';
@injectable
class RegisterUseCase {
  final AuthRepository _authRepository;
  RegisterUseCase(this._authRepository);

  Future<AuthResponse> invoke(RegisterRequest registerRequest){
    return _authRepository.register(registerRequest);
  }
}