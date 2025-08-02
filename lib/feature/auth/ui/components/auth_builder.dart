import 'package:client/feature/auth/domain/entities/auth_state/auth_cubit.dart';
import 'package:client/feature/auth/domain/error_entity/error_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBuilder extends StatelessWidget{
  const AuthBuilder({
    Key? key, 
  required this.isNotAuthorized, 
  required this.isWaiting, 
  required this.isAuthorized,
  })  : super(key:key);

  final WidgetBuilder isNotAuthorized;
  final WidgetBuilder isWaiting;
  final ValueWidgetBuilder isAuthorized;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      builder: (context, state) {
        return state.when(
          notAuthorizes:() => isNotAuthorized(context), 
          authorizes:(userEntity) => isAuthorized(context, userEntity, this), 
          waiting:() => isWaiting(context), 
          error:(error) => isNotAuthorized(context),
          );
       },
       listenWhen: ((previouse, current) =>
        previouse.mapOrNull(
          error: (value) => value,
        ) !=
        current.mapOrNull(
          error: (value) => value,
          )),
      listener: (context, state) {
        state.whenOrNull(
          error: (error) => _showSnackBar(context, ErrorEntity.fromException(error)),
        );
      },
    );
    
  }

  void _showSnackBar(BuildContext context, ErrorEntity error){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 5),
        content: SingleChildScrollView(
        child: Text(
          maxLines: 5, "Error: ${error.errorMessage}, Message: ${error.message}"),
      )));
  }

}