
import 'package:dart_package_1/src/Blog/blog_api.dart';
import 'package:dart_package_1/src/client.dart';

final String baseUrl = 'https://gateway.esite-lab.com/api/v1/base/public';
final String tenant = 'morshed-website';
void main() async {
  final client = EsiteClient(baseUrl: baseUrl, tenant: tenant);
  BlogApi blogApi = BlogApi(esiteClient: client);
  final response = await blogApi.getAll();
  print(response.content);

  final res = await blogApi.getBySlug(response.content.first.slug); 
  print(res);
}
