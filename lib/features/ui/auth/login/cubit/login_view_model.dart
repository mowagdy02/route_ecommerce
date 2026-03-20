import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:route_ecommerce/core/exceptions/app_exceptions.dart';
import 'package:route_ecommerce/domain/entities/request/login/login_request.dart';
import 'package:route_ecommerce/domain/use_cases/login_use_case.dart';
import 'package:route_ecommerce/features/ui/auth/auth_states.dart';

@injectable
class LoginViewModel extends Cubit<AuthStates>{
  final LoginUseCase _loginUseCase;
  LoginViewModel(this._loginUseCase):super(AuthLoadingState());

  Future<void> login({required String email, required String password}) async {
    try{
      emit(AuthLoadingState());
      LoginRequest loginRequest = LoginRequest(
        password: password,
        email: email
      );
      var authResponse = await _loginUseCase.invoke(loginRequest);
      emit(AuthSuccessState(authResponse: authResponse));
    }on DioException catch(e){
      String message = (e.error is AppException)? (e.error as AppException ).message:
      "UnExpected Error";
      emit(AuthErrorState(errorMessage: ServerException(message: message)));
    }on AppException catch(e){
      emit(AuthErrorState(errorMessage: ServerException(message: e.message)));
    }
    catch(e){
      emit(AuthErrorState(errorMessage: UnexpectedException(message: e.toString())));
    }
  }

}