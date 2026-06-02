class RatingResponse {
  final String? status;
  final String? message;

  RatingResponse({this.status, this.message});

  factory RatingResponse.fromJson(Map<String, dynamic> json) {
    return RatingResponse(
      status: json['status'],
      message: json['message'],
    );
  }
}