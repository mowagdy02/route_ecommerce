import 'package:route_ecommerce/api/model/request/login/login_request_dto.dart';
import 'package:route_ecommerce/domain/entities/request/login/login_request.dart';

extension LoginRequestMappper on LoginRequest{
  LoginRequestDto toLoginRequestDto(){
    return LoginRequestDto(
      password: password,
      email: email
    );
  }
}