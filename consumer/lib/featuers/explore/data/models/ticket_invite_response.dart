import 'package:equatable/equatable.dart';

class TicketInviteResponse extends Equatable {
  final TicketInviteData? data;
  final String? message;
  final dynamic error;
  final int? statusCode;

  const TicketInviteResponse({
    this.data,
    this.message,
    this.error,
    this.statusCode,
  });

  factory TicketInviteResponse.fromJson(Map<String, dynamic> json) {
    return TicketInviteResponse(
      data: json['data'] != null ? TicketInviteData.fromJson(json['data']) : null,
      message: json['message'],
      error: json['error'],
      statusCode: json['statusCode'],
    );
  }

  @override
  List<Object?> get props => [data, message, error, statusCode];
}

class TicketInviteData extends Equatable {
  final int id;
  final String paymentIntentId;
  final int adults;
  final int childrens;
  final String type;
  final int amount;
  final String currency;
  final String paymentStatus;
  final int organizationTmoSiteId;
  final int userId;
  final int siteLanguage;
  final String createdAt;
  final String updatedAt;
  final String? qrCode;

  const TicketInviteData({
    required this.id,
    required this.paymentIntentId,
    required this.adults,
    required this.childrens,
    required this.type,
    required this.amount,
    required this.currency,
    required this.paymentStatus,
    required this.organizationTmoSiteId,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    required this.qrCode,
    required this.siteLanguage
  });

  factory TicketInviteData.fromJson(Map<String, dynamic> json) {
    return TicketInviteData(
      id: json['id'],
      paymentIntentId: json['payment_intent_id'],
      adults: json['adults'],
      childrens: json['childrens'],
      type: json['type'],
      amount: json['amount'],
      currency: json['currency'],
      paymentStatus: json['payment_status'],
      organizationTmoSiteId: json['organization_tmo_site_id'],
      userId: json['user_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      qrCode: json['qr_code'],
      siteLanguage: json['site_language'] ?? 1,
    );
  }

  @override
  List<Object?> get props => [
    id,
    paymentIntentId,
    adults,
    childrens,
    type,
    amount,
    currency,
    paymentStatus,
    organizationTmoSiteId,
    userId,
    createdAt,
    updatedAt,
    qrCode,
  ];
}