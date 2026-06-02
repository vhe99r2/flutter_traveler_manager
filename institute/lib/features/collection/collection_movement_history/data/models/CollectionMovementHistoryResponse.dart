import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/CollectionMovementHistoryDataItems.dart';

class CollectionMovementHistoryResponse {
  List<CollectionMovementHistoryDataItems>? data;
  String? message;
  Null error;
  int? statusCode;

  CollectionMovementHistoryResponse(
      {this.data, this.message, this.error, this.statusCode});

  CollectionMovementHistoryResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <CollectionMovementHistoryDataItems>[];
      json['data'].forEach((v) {
        data!.add(CollectionMovementHistoryDataItems.fromJson(v));
      });
    }
    message = json['message'];
    error = json['error'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    data['error'] = error;
    data['statusCode'] = statusCode;
    return data;
  }
}
