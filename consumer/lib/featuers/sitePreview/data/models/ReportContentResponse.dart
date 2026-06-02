class ReportContentResponse {
  final String message;
  final dynamic error;
  final int statusCode;

  ReportContentResponse({required this.statusCode, this.error,required this.message});

  factory ReportContentResponse.fromJson(Map<String, dynamic> json) {
    return ReportContentResponse(
      message: json['message'] ?? '',
      error: json['error'],
      statusCode: json['statusCode'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'error': error,
      'statusCode': statusCode,
    };
  }
}