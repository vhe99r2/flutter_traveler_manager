/// filePath : "collection/objects3d/1767947055817_16a690b793438f4bafc2743e6b87318bcf821cd27712bd200cf3ff0befcf09c1.obj"
/// url : "https://testing-proj12.s3.us-east-1.amazonaws.com/tmo/uploads/collection/objects3d/1767947055817_16a690b793438f4bafc2743e6b87318bcf821cd27712bd200cf3ff0befcf09c1.obj?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Content-Sha256=UNSIGNED-PAYLOAD&X-Amz-Credential=AKIA3FLDYMWCU23FIRNF%2F20260109%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20260109T082421Z&X-Amz-Expires=3600&X-Amz-Signature=e655c4c6d310688d9307cb17e23016a24fa7b57dfa35212171d7f44be87b30e2&X-Amz-SignedHeaders=host&x-amz-checksum-mode=ENABLED&x-id=GetObject"

class UploadThreeDData {
  UploadThreeDData({
      String? filePath, 
      String? url,}){
    _filePath = filePath;
    _url = url;
}

  UploadThreeDData.fromJson(dynamic json) {
    _filePath = json['filePath'];
    _url = json['url'];
  }
  String? _filePath;
  String? _url;
  UploadThreeDData copyWith({  String? filePath,
  String? url,
}) => UploadThreeDData(  filePath: filePath ?? _filePath,
  url: url ?? _url,
);
  String? get filePath => _filePath;
  String? get url => _url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['filePath'] = _filePath;
    map['url'] = _url;
    return map;
  }

}