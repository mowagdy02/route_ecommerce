import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:retrofit/retrofit.dart';
import 'package:route_ecommerce/api/model/request/login/login_request_dto.dart';
import 'package:route_ecommerce/api/model/request/register/register_request_dto.dart';
import 'package:route_ecommerce/api/model/response/auth/auth_response_dto.dart';
import 'end_points.dart';

part 'api_services.g.dart';

@RestApi()
abstract class ApiServices {
  factory ApiServices(Dio dio, {String? baseUrl}) = _ApiServices;

 @POST(EndPoints.loginApi)
  Future<AuthResponseDto> login(@Body() LoginRequestDto loginRequest);

  @POST(EndPoints.registerApi)
  Future<AuthResponseDto> register(@Body() RegisterRequestDto registerRequest);

}

//  @POST('/tasks')
//   Future<Task> createTask(@Body() Task task);