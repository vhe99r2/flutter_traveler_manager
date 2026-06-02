// features/collection/collection_view/data/models/add_thumbnail_response.dart

class AddThumbnailResponse {
  final bool success;
  final String message;

  AddThumbnailResponse({required this.success, required this.message});

  factory AddThumbnailResponse.fromJson(Map<String, dynamic> json) {
    return AddThumbnailResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }
}