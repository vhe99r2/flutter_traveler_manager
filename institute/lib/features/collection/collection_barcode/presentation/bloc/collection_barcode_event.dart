import 'package:flutter/material.dart';

@immutable
sealed class CollectionBarcodeEvent {}

class GetBarcodeListDataEvent extends CollectionBarcodeEvent {
  GetBarcodeListDataEvent();
}

class CreateBarcodeEvent extends CollectionBarcodeEvent {
  CreateBarcodeEvent();
}

class DeleteBarcodeEvent extends CollectionBarcodeEvent {
  DeleteBarcodeEvent();
}
