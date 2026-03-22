import 'package:dart_package_1/src/Blog/models/blog.dart';
import 'package:dart_package_1/src/client.dart';
import 'package:dart_package_1/src/enums/language.dart';
import 'package:dart_package_1/src/models/api_list_response.dart';
import 'package:dart_package_1/src/models/api_query.dart';

class BlogApi {
  final EsiteClient esiteClient;

  BlogApi({required this.esiteClient});

  /// get all blogs from the specified tenant
  Future<ApiListResponse<Blog>> getAll({
    Language? lang,
    ApiListQueryParams? params,
  }) async {
    return await esiteClient.get(
      '/blog',
      params: params,
      formJsonT: (json) => Blog.fromJson(json as dynamic),
    );
  }
  /// get a single blog using the blog slug
  Future<BlogExpanded> getBySlug(String slug, {Language? lang}) async {
    final response = await esiteClient.getById('/blog', slug);
    return BlogExpanded.fromJson(response);
  }
}
