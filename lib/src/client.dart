import 'package:esite_cms_sdk/src/enums/language.dart';
import 'package:esite_cms_sdk/src/models/api_list_response.dart';
import 'package:esite_cms_sdk/src/models/api_query.dart';
import 'package:dio/dio.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';

class EsiteClient {
  final String baseUrl, tenant;

  late Dio dioInstance;

  EsiteClient({required this.baseUrl, required this.tenant}) {
    dioInstance = Dio(BaseOptions(baseUrl: baseUrl));

    initInterceptors();
  }

  void initInterceptors() {
    dioInstance.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers.putIfAbsent('X-Api-Tenant', () => tenant);
          handler.next(options);
        },
      ),
    );

    dioInstance.interceptors.add(
      TalkerDioLogger(
        settings: const TalkerDioLoggerSettings(
          printRequestHeaders: true,
          printResponseHeaders: true,
          printResponseMessage: true,
        ),
      ),
    );
  }

  Future<ApiListResponse<T>> get<T>(
    String path, {
    Language? lang = Language.en,
    ApiListQueryParams? params,
    Map<String, dynamic>? headers,
    required T Function(dynamic json) formJsonT,
  }) async {
    final response = await dioInstance.get(
      path,
      queryParameters: {
        'lang': lang?.name,
        if (params != null) ...params.toJson(),
      },
      options: Options(headers: headers),
    );
    return ApiListResponse.fromJson(response.data, formJsonT);
  }

  Future getById(
    String path,
    String id, {
    Map<String, dynamic>? headers,
    Language? lang = Language.en,
  }) async {
    final response = await dioInstance.get(
      '$path/$id',
      queryParameters: {'lang': lang?.name},
      options: Options(headers: headers),
    );
    return response.data;
  }

  Future delete(String path, String id, {Map<String, dynamic>? headers}) async {
    final response = await dioInstance.delete(
      '$path/$id',
      options: Options(headers: headers),
    );
    return response.data;
  }
}
