import 'package:client/app/ui/app_loader.dart';
import 'package:client/app/ui/components/app_snack_bar.dart';
import 'package:client/feature/posts/domain/state/post_cubit.dart';
import 'package:client/feature/posts/ui/post_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostList extends StatelessWidget{
    
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PostBloc, PostState>(
      listener: (context, state) {
       if(state.asyncSnapshot?.hasError ?? false){
        AppSnackBar.showSnackBarWithMessage(context, state.asyncSnapshot?.error.toString() ?? '');
       }
      },
      builder : (context, state) {
          if(state.postList.isNotEmpty) {
            return NotificationListener<ScrollEndNotification>(
              onNotification: (notification){
                if(notification.metrics.maxScrollExtent == notification.metrics.pixels){
                    context.read<PostBloc>().add(PostEvent.fetch());
                    return true;
                }
                
                return false;
              },
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: state.postList.length,
                itemBuilder: (context, index){
                return PostItem(postEntity: state.postList[index],);
                        },
                        ),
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