// Add new file or add to existing model file
class DeleteAudioParams {
  final int audioId;

  DeleteAudioParams({
    required this.audioId,
  });
}

class DeleteAudioResponse {
  final String? message;
  final bool? success;
  final int? statusCode;

  DeleteAudioResponse({
    this.message,
    this.success,
    this.statusCode,
  });

  factory DeleteAudioResponse.fromJson(Map<String, dynamic> json) {
    return DeleteAudioResponse(
      message: json['message'],
      success: json['success'],
      statusCode: json['statusCode'],
    );
  }
}