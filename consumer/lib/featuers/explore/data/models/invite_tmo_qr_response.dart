class InviteTmoQrResponse {
  final String data;
  final String message;
  final String? error;
  final int statusCode;

  InviteTmoQrResponse({
    required this.data,
    required this.message,
    this.error,
    required this.statusCode,
  });

  factory InviteTmoQrResponse.fromJson(Map<String, dynamic> json) {
    return InviteTmoQrResponse(
      data: json['data'],
      message: json['message'],
      error: json['error'],
      statusCode: json['statusCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data,
      'message': message,
      'error': error,
      'statusCode': statusCode,
    };
  }
}
