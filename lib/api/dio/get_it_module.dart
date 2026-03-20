
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:route_ecommerce/api/api_services.dart';
import 'package:route_ecommerce/api/dio/dio_interceptors.dart';
import 'package:route_ecommerce/api/end_points.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
@module
abstract class GetItModule {
  @singleton
  BaseOptions get baseOptions => BaseOptions(
    baseUrl: EndPoints.baseurl,
    receiveTimeout: Duration(seconds: 5),
    sendTimeout: Duration(seconds: 5)
  );
  @singleton
  PrettyDioLogger get prettyDioLogger => PrettyDioLogger(
    requestHeader: true,
    requestBody: true,
    responseBody: true,
    responseHeader: true,
    error: true,
    request: true
  );
  @singleton
  Dio provideDio (BaseOptions baseOptions , PrettyDioLogger prettyDioLogger){
    var dio = Dio(baseOptions);
     dio.interceptors.add(DioInterceptors());
    dio.interceptors.add(prettyDioLogger);
    return dio;
  }
  @singleton
  ApiServices get apiServices => ApiServices(provideDio(baseOptions,
      prettyDioLogger));
}