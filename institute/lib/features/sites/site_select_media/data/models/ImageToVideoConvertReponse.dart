class ImageToVideoConvertReponse {
  final ImageToVideoConvertData data;
  final String message;
  final String? error;
  final int statusCode;

  ImageToVideoConvertReponse({
    required this.data,
    required this.message,
    this.error,
    required this.statusCode,
  });

  // Factory constructor to create an instance from a JSON map
  factory ImageToVideoConvertReponse.fromJson(Map<String, dynamic> json) {
    return ImageToVideoConvertReponse(
      data: ImageToVideoConvertData.fromJson(json['data']),
      message: json['message'],
      error: json['error'],
      statusCode: json['statusCode'],
    );
  }

  // Convert the instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'data': data.toJson(),
      'message': message,
      'error': error,
      'statusCode': statusCode,
    };
  }
}

class ImageToVideoConvertData {
  final String videoUrl;
  final int videoId;
  final int collectionImageId;


  ImageToVideoConvertData({required this.videoUrl,required this.videoId, required this.collectionImageId});

  factory ImageToVideoConvertData.fromJson(Map<String, dynamic> json) {
    return ImageToVideoConvertData(
      videoUrl: json['video_link'],
      videoId: json['video_id'],
       collectionImageId: json['collection_image_id']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'video_link': videoUrl,
      'video_id':videoId,
      'collection_image_id':collectionImageId
    };
  }
}
