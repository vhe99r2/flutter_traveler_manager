import 'package:flutter/material.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_barcode/data/models/CollectionBarcodeListResponse.dart';

import '../../data/models/CreateBarcodeResponse.dart';

@immutable
sealed class CollectionBarcodeState {}

final class CollectionBarcodeInitial extends CollectionBarcodeState {}

final class BarcodeListLoading extends CollectionBarcodeState {}

final class BarcodeListSuccess extends CollectionBarcodeState {
  final CollectionBarcodeListResponse response;
  BarcodeListSuccess(this.response);
}

final class DeleteBarcode extends CollectionBarcodeState {
  DeleteBarcode();
}

final class CreateBarcodeSuccess extends CollectionBarcodeState {
  final CreateBarcodeResponse response;
  CreateBarcodeSuccess(this.response);
}

final class BarcodeListFail extends CollectionBarcodeState {
  final Failure failure;
  BarcodeListFail(this.failure);
  @override
  List<Object> get props => [failure];
}
