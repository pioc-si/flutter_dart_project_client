import 'package:client/feature/auth/domain/entities/auth_repository.dart';
import 'package:client/feature/auth/domain/entities/user_entity/user_entity.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepository)
@test
class MockAuthRepository implements AuthRepository{
  @override
  Future gerProfile() {
    throw UnimplementedError();
  }

  @override
  Future passwordUpdate({required String oldPassword, required String newPassword}) {
    throw UnimplementedError();
  }

  @override
  Future refreshToken({required String refreshToken}) {
    throw UnimplementedError();
  }

  @override
  Future signIn({
    required String password, 
    required String username}) {
     return Future.delayed(Duration(seconds: 2),(){
        throw Exception("Test");
        return UserEntity(
          email: "testEmail", 
          username: username, 
          id: "-1",
          );
      });
  }

  @override
  Future signUp(
    {required String password, 
    required String username, 
    required String email
    }) {
      return Future.delayed(Duration(seconds: 2),(){
        return UserEntity(
          email: email, 
          username: username, 
          id: "-1",
          );
      });
   
  }

  @override
  Future userUpdate({String? username, String? email}) {
    throw UnimplementedError();
  }

}