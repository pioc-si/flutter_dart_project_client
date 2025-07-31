import 'package:client/app/ui/components/app_text_button.dart';
import 'package:client/app/ui/components/app_text_field.dart';
import 'package:client/feature/auth/domain/entities/auth_state/auth_cubit.dart';
import 'package:client/feature/auth/ui/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget{
  LoginScreen({Key? key}) : super(key: key);

  final controllerLogin = TextEditingController();
  final controllerPassword = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("LoginScreen"),),
      body: Form(
        key: formKey,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 30, right: 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppTextField(
                  controller: controllerLogin,
                  labelText: "login",
                ),
                const SizedBox(height: 16),
                AppTextField(
                  obscureText:true ,
                  controller: controllerPassword,
                  labelText: "password",
                ),const SizedBox(height: 16),
                  AppTextButton(
                    onPressed: () {
                      if(formKey.currentState?.validate() == true) {
                        //print("OK");
                        _onTapToSignIn(context.read<AuthCubit>());
                      }
                    }, 
                    text: "Login",
                  ),
                    const SizedBox(height: 16),
                    AppTextButton(
                      backgroudColor: Colors.blueGrey,
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => RegisterScreen()));
                    }, 
                    text: "Registration",
                  ),
              ],
            ),
          ),
        ),
      )
    );
  }

  void _onTapToSignIn(AuthCubit authCubit) => authCubit.signIn(
    username: controllerLogin.text, password: controllerPassword.text);

}