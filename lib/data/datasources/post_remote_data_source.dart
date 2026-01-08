import 'package:proapiaqavia/core/network/api_service.dart';
import 'package:proapiaqavia/data/model/post_model.dart';

class PostRemoteDataSource {
  final ApiService apiService;

  PostRemoteDataSource(this.apiService);

  Future<List<PostModel>> getPosts() async {
    return await apiService.getPosted().then((data) {
      return data.map<PostModel>((json) => PostModel.fromJson(json)).toList();
    });
  }
}

// Future<PostModel> getPostById(int id) async {
//   return await apiService.getPostApi(id).then((json) {
//     return PostModel.fromJson(json);
//   });
