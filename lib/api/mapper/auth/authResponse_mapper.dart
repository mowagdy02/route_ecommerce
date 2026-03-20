import 'package:route_ecommerce/api/mapper/auth/user_mapper.dart';
import 'package:route_ecommerce/api/model/response/auth/auth_response_dto.dart';
import 'package:route_ecommerce/domain/entities/response/auth/auth_response.dart';

extension AuthresponseMapper on AuthResponseDto{
  AuthResponse toAuthResponse(){
    return AuthResponse(
      message: message,
      token: token,
      user: user?.toUser(),
    );
  }
}