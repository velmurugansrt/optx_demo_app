import 'package:optx_datadog_demo/data/api/api_client.dart';
import 'package:optx_datadog_demo/data/models/models.dart';

/// JSONPlaceholder (https://jsonplaceholder.typicode.com) – free fake REST API.
class DemoRepository {
  DemoRepository({ApiClient? client}) : _client = client ?? ApiClient();

  static final DemoRepository instance = DemoRepository();

  final ApiClient _client;

  List<Map<String, dynamic>> _list(dynamic json) =>
      (json as List<dynamic>).cast<Map<String, dynamic>>();

  Future<List<PostModel>> getPosts() async =>
      _list(await _client.get('/posts')).map(PostModel.fromJson).toList();

  Future<PostModel> getPost(int id) async => PostModel.fromJson(
    await _client.get('/posts/$id') as Map<String, dynamic>,
  );

  Future<List<CommentModel>> getComments(int postId) async =>
      _list(await _client.get('/posts/$postId/comments'))
          .map(CommentModel.fromJson)
          .toList();

  Future<List<UserModel>> getUsers() async =>
      _list(await _client.get('/users')).map(UserModel.fromJson).toList();

  Future<UserModel> getUser(int id) async => UserModel.fromJson(
    await _client.get('/users/$id') as Map<String, dynamic>,
  );

  Future<List<TodoModel>> getTodos() async => _list(
    await _client.get('/todos', query: <String, String>{'_limit': '30'}),
  ).map(TodoModel.fromJson).toList();

  Future<List<AlbumModel>> getAlbums() async => _list(
    await _client.get('/albums', query: <String, String>{'_limit': '30'}),
  ).map(AlbumModel.fromJson).toList();

  Future<PostModel> createPost({
    required String title,
    required String body,
  }) async => PostModel.fromJson(
    await _client.post('/posts', <String, Object?>{
      'title': title,
      'body': body,
      'userId': 1,
    }) as Map<String, dynamic>,
  );

  /// Intentionally hits a missing endpoint to produce a 404 RUM resource error.
  Future<dynamic> callBrokenEndpoint() =>
      _client.get('/this-endpoint-does-not-exist');
}
