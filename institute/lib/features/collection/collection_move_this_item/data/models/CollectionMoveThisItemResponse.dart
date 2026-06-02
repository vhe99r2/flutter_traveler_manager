import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';

import 'CollectionMoveThisItemData.dart';

class CollectionMoveThisItemResponse {
  int? statusCode;
  String? message;
  List<CollectionMoveThisItemDataItems>? data;

  CollectionMoveThisItemResponse({this.statusCode, this.message, this.data});

  CollectionMoveThisItemResponse.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CollectionMoveThisItemDataItems>[];
      json['data'].forEach((v) {
        data!.add(CollectionMoveThisItemDataItems.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['statusCode'] = statusCode;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
