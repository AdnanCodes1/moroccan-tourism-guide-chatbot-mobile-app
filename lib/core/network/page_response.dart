class PageResponse<T> {
  const PageResponse({
    required this.content,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
    required this.first,
    required this.last,
  });

  final List<T> content;
  final int page;
  final int size;
  final int totalElements;
  final int totalPages;
  final bool first;
  final bool last;

  factory PageResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final rawContent = json['content'];
    if (rawContent is! List) {
      throw const FormatException('Paged response content must be a list.');
    }
    return PageResponse<T>(
      content: rawContent
          .map((item) {
            if (item is! Map<String, dynamic>) {
              throw const FormatException('Page item must be a JSON object.');
            }
            return fromJson(item);
          })
          .toList(growable: false),
      page: json['page'] as int,
      size: json['size'] as int,
      totalElements: json['totalElements'] as int,
      totalPages: json['totalPages'] as int,
      first: json['first'] as bool,
      last: json['last'] as bool,
    );
  }
}
