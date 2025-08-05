part of 'detail_post_cubit.dart';



@freezed
class DetailPostState with _$DetailPostState{
  factory DetailPostState({
  @Default(AsyncSnapshot.nothing()) AsyncSnapshot asyncSnapshot,
  PostEntity? postEntity,
  }) = _DetailPostState;
}