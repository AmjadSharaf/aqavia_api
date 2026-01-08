
import 'package:proapiaqavia/core/network/dio_client.dart';

class ApiService {

  final DioClient _dioClient = DioClient();

  ApiService(DioClient dioClient);
  
  

  Future<List<dynamic>> getPosted() async {
    final response = await _dioClient.get('/posts');
    return response.data;
  }

  Future<List<dynamic>> getPostApi(int id) async {
    final response = await _dioClient.get('/posts/$id');
    return response.data;
  }
}

