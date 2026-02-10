class ImageUploadResponse {
  final bool success;
  final String fileName;
  final String url;

  ImageUploadResponse({
    required this.success,
    required this.fileName,
    required this.url,
  });

  factory ImageUploadResponse.fromJson(Map<String, dynamic> json) {
    return ImageUploadResponse(
      success: json['success'] as bool,
      fileName: json['fileName'] as String,
      url: json['url'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'fileName': fileName,
      'url': url,
    };
  }
}
