import 'package:client/app/ui/app_loader.dart';
import 'package:client/feature/posts/domain/state/post_cubit.dart';
import 'package:client/feature/posts/ui/post_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostList extends StatelessWidget{
    
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PostCubit, PostState>(
      listener: (context, state) {
       
      },
      builder : (context, state) {
          if(state.postList.isNotEmpty) {
            return ListView.builder(
              shrinkWrap: true,
              itemCount: state.postList.length,
              itemBuilder: (context, index){
              return PostItem(postEntity: state.postList[index],);
          },
          );
          }

         if (state.asyncSnapshot?.connectionState == ConnectionState.waiting){
          return AppLoader();
         }
         return SizedBox.shrink();

      },
    );
  }
}