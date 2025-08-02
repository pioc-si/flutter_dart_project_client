
part of 'auth_cubit.dart';

@freezed
class AuthState with _$AuthState {
  factory AuthState.notAuthorizes() = _AuthStateNotAuthorized;
  factory AuthState.authorizes(UserEntity userEntity) = _AuthStateAuthorized;
  factory AuthState.waiting() = _AuthStateWaiting;
  factory AuthState.error(dynamic error) = _AuthStateError;


  factory AuthState.fromJson(Map<String, dynamic> json) => 
  _$AuthStateFromJson(json);

    
}