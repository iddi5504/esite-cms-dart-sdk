import 'package:esite_cms_sdk/src/Blog/models/blog.dart';
import 'package:esite_cms_sdk/src/client.dart';
import 'package:esite_cms_sdk/src/enums/language.dart';
import 'package:esite_cms_sdk/src/models/api_list_response.dart';
import 'package:esite_cms_sdk/src/models/api_query.dart';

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

  // Delete a blog by slug
  Future<void> deleteBySlug(String slug) async {
    await esiteClient.delete('/blog', slug);
  }
}
