import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proapiaqavia/data/datasources/post_remote_data_source.dart';
import 'package:proapiaqavia/presentation/cubit/post_state.dart';

class PostCubit extends Cubit<PostState> {
  final PostRemoteDataSource remoteDataSource;

  PostCubit(this.remoteDataSource) : super(PostInitial());

  Future<void> fetchPosts() async {
    emit(PostLoading());
    try {
      final posts = await remoteDataSource.getPosts();

      if (posts.isEmpty) {
        emit(PostLoaded([]));
      } else {
        emit(PostLoaded(posts));
      }
    } catch (e) {
      emit(PostError('حدث خطأ: ${e.toString()}'));
    }
  }
}
