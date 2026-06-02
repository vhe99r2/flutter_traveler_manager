class AddTravelersItemResponse {
  String? data;
  String? message;
  dynamic? error;
  int? statusCode;

  AddTravelersItemResponse(
      {this.data, this.message, this.error, this.statusCode});

  AddTravelersItemResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'];
    message = json['message'];
    error = json['error'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['data'] = this.data;
    data['message'] = this.message;
    data['error'] = this.error;
    data['statusCode'] = this.statusCode;
    return data;
  }
}
