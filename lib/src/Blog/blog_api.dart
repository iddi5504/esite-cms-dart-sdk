import 'package:dart_package_1/src/Blog/models/blog.dart';
import 'package:dart_package_1/src/client.dart';
import 'package:dart_package_1/src/enums/language.dart';
import 'package:dart_package_1/src/models/api_list_response.dart';
import 'package:dart_package_1/src/models/api_query.dart';

class BlogApi {
  final EsiteClient esiteClient;

  BlogApi({
    required this.esiteClient
  });

   Future<ApiListResponse<Blog>> getAll({
    Language? lang,
    ApiListQueryParams? params,
  }) {
    final response = esiteClient.get(
      '/blog',
      params: params,
      formJsonT: (json) => Blog.fromJson(json as dynamic),
    );
    return response;
  }
}