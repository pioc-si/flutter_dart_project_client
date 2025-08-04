import 'package:client/app/di/init_di.dart';
import 'package:client/feature/auth/domain/entities/auth_state/auth_cubit.dart';
import 'package:client/feature/auth/domain/entities/user_entity/user_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/domain/app_api.dart';

class UserScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text ("Profile page",),
      actions: [
        IconButton(
          onPressed: () {
          Navigator.pop(context);
          context.read<AuthCubit>().logOut();
        } , 
        icon: Icon(Icons.exit_to_app))
      ],
      ),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          final userEntity = state.whenOrNull(
            authorizes: (userEntity) => 
            userEntity);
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
                  TextButton(onPressed: () {}, child: Text("Update password")),
                  TextButton(onPressed: () {
                    locator.get<AppApi>().userUpdate(
                      email: "testtest"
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