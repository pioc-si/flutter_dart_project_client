import 'package:client/app/di/init_di.dart';
import 'package:client/app/ui/app_loader.dart';
import 'package:client/app/ui/components/app_snack_bar.dart';
import 'package:client/app/ui/components/app_text_button.dart';
import 'package:client/app/ui/components/app_text_field.dart';
import 'package:client/feature/auth/domain/entities/auth_state/auth_cubit.dart';
import 'package:client/feature/auth/domain/entities/user_entity/user_entity.dart';
import 'package:client/feature/auth/domain/error_entity/error_entity.dart';
import 'package:client/feature/posts/domain/state/post_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/domain/app_api.dart';

class UserScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text ("Profile page",),
      actions: [
        IconButton(
          onPressed: () {
          Navigator.pop(context);
          context.read<AuthCubit>().logOut();
          context.read<PostCubit>().logOut();
        } , 
        icon: Icon(Icons.exit_to_app))
      ],
      ),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
            state.whenOrNull(authorizes:(userEntity) {
              if(userEntity.userState?.hasData == true) {
                AppSnackBar.showSnackBarWithMessage(
                  context, userEntity.userState?.data);
              }
              if(userEntity.userState?.hasError == true) {
                AppSnackBar.showSnackBarWithError(
                  context, ErrorEntity.fromException(userEntity.userState?.error));
              }
            } ,
            );
        },
        builder: (context, state) {
          final userEntity = state.whenOrNull(
            authorizes: (userEntity) => 
            userEntity);
            if(userEntity?.userState?.connectionState == ConnectionState.waiting){
              return AppLoader();
            }
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              Row(
                children: [
                CircleAvatar(
                  child: Text(
                    userEntity?.username.split("").first ?? "No data" ),
                ),
                const SizedBox(width: 16,),
                Column(
                  children: [
                    Row(),
                    Text(userEntity?.username?? ""),
                    Text(userEntity?.email?? ""),
                  ],
                )
              ],),
              SizedBox(height: 16,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(onPressed: () {
                    showDialog(
                      context: context, 
                      builder: (context) => _UserUpdatePasswordDialog(),
                       );
                    
                  }, child: Text("Update password")),
                  TextButton(onPressed: () {
                    showDialog(
                      context: context, 
                      builder: (context) => _UserUpdateDialog(),
                       );
                    
                  }, child: Text("Update data"))
                ],
              )
            ],),
          );
        }
      )
    );
  }
}

class _UserUpdateDialog extends StatefulWidget{
  const _UserUpdateDialog({super.key});

  @override
  State<_UserUpdateDialog> createState() => _UserUpdateDialogState();
}

class _UserUpdateDialogState extends State<_UserUpdateDialog> {
  final emailController = TextEditingController();
  final usernameController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(

      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              AppTextField(controller: usernameController, labelText: "username"),
              SizedBox(height: 16,),
              AppTextField(controller: emailController, labelText: "email"),
              SizedBox(height: 16,),
              AppTextButton(onPressed: () { 
                Navigator.pop(context);
                context.read<AuthCubit>().userUpdate(email: emailController.text,
                username: usernameController.text);
              }, text: "Apply"),
            ],
          ),
        )
      ],
    );
  }
}



class _UserUpdatePasswordDialog extends StatefulWidget{
  const _UserUpdatePasswordDialog({super.key});

  @override
  State<_UserUpdatePasswordDialog> createState() => _UserUpdatePasswordDialogState();
}

class _UserUpdatePasswordDialogState extends State<_UserUpdatePasswordDialog> {
  final newController = TextEditingController();
  final oldController = TextEditingController();

  @override
  void dispose() {
    newController.dispose();
    oldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(

      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              AppTextField(controller: oldController, labelText: "old password"),
              SizedBox(height: 16,),
              AppTextField(controller: newController, labelText: "new password"),
              SizedBox(height: 16,),
              AppTextButton(onPressed: () { 
                Navigator.pop(context);
                context.read<AuthCubit>().passwordUpdate(
                  newPassword: newController.text,
                oldPassword: oldController.text);
              }, text: "Apply"),
            ],
          ),
        )
      ],
    );
  }
}



