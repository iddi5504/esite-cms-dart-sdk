# Esite CMS Dart SDK

A comprehensive Dart SDK for interacting with the Esite CMS API. This package provides a clean, type-safe interface for managing content, blogs, and other resources in your Esite CMS-powered applications.

## Features

- **Multi-tenant support** - Seamlessly work with multiple Esite CMS tenants
- **Type-safe API calls** - Full type safety with generated serialization code
- **Blog Management** - Complete Blog API for retrieving and managing blog posts
- **Multi-language support** - Built-in support for English (en) and Arabic (ar)
- **Query parameters** - Flexible filtering, sorting, and pagination
- **Logging & debugging** - Integrated request/response logging with Talker
- **Error handling** - Comprehensive error handling with Dio

## Getting started

### Prerequisites

- Dart SDK 3.10.1 or higher
- An Esite CMS instance with API access

### Installation

Add this package to your `pubspec.yaml`:

```yaml
dependencies:
  dart_package_1: ^1.0.0
```

Then run:

```bash
dart pub get
```

## Usage

### Basic Setup

Initialize the Esite client with your API base URL and tenant identifier:

```dart
import 'package:dart_package_1/src/client.dart';
import 'package:dart_package_1/src/Blog/blog_api.dart';

final client = EsiteClient(
  baseUrl: 'https://gateway.esite-lab.com/api/v1/base/public',
  tenant: 'your-tenant-name',
);
```

### Fetching Blog Posts

```dart
final blogApi = BlogApi(esiteClient: client);

// Get all blog posts
final response = await blogApi.getAll();
for (var blog in response.content) {
  print('${blog.title} - ${blog.slug}');
}

// Get blog posts with filtering and pagination
final params = ApiListQueryParams(
  page: 1,
  limit: 10,
  sortBy: 'createdAt',
  sortOrder: SortOrder.desc,
);
final filteredResponse = await blogApi.getAll(params: params);

// Get a specific blog post by slug
final blogPost = await blogApi.getBySlug('my-blog-slug');
print(blogPost.content);
```

### Language Support

Specify the language for API responses:

```dart
import 'package:dart_package_1/src/enums/language.dart';

// Get blog posts in Arabic
final response = await blogApi.getAll(lang: Language.ar);

// Get blog posts in English (default)
final response = await blogApi.getAll(lang: Language.en);
```

### Query Parameters

The `ApiListQueryParams` class provides flexible filtering and pagination:

- `page` - Page number for pagination
- `limit` - Number of items per page
- `sortBy` - Field to sort by
- `sortOrder` - Sort direction (asc/desc)
- `search` - Search query
- `title` - Filter by title
- `startDate` / `endDate` - Date range filtering
- And more...

## API Reference

### EsiteClient

The main client class for all API operations.

**Constructor:**
```dart
EsiteClient({
  required String baseUrl,
  required String tenant,
})
```

**Methods:**
- `get<T>()` - Generic GET request with type safety
- `getById()` - Fetch a resource by ID

### BlogApi

Handles all blog-related operations.

**Constructor:**
```dart
BlogApi({required EsiteClient esiteClient})
```

**Methods:**
- `getAll()` - Retrieve all blog posts with optional filtering
- `getBySlug(String slug)` - Get a specific blog post by slug

## Models

The SDK includes comprehensive models for type-safe API interactions:

- `Blog` - Blog post data
- `BlogExpanded` - Blog post with expanded content
- `ApiListResponse<T>` - Paginated API response wrapper
- `ApiQuery` - Query parameters for filtering

## Logging

The SDK automatically logs all HTTP requests and responses using the Talker logger. This helps with debugging and monitoring API interactions.

## Error Handling

The SDK uses Dio for HTTP operations. Handle errors appropriately:

```dart
try {
  final response = await blogApi.getAll();
} catch (e) {
  print('Error: $e');
}
```

## Contributing

Contributions are welcome! Please feel free to submit pull requests or open issues for bugs and feature requests.

## License

This project is licensed under the MIT License - see the LICENSE file for details.
