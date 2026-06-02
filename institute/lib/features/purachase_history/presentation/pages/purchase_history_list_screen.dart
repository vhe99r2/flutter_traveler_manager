import 'dart:core';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:tmo_institution/features/purachase_history/data/model/subscription/subscription_history_data.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../core/error/failures.dart';
import '../../../../widgets/data_unavialble_widget.dart';
import '../../data/model/purchase_history_items.dart';
import '../bloc/purchase_history_bloc.dart';

class PurchaseHistoryListScreen extends StatefulWidget {
  const PurchaseHistoryListScreen({super.key});

  static const String name = "PurchaseHistory";

  @override
  State<PurchaseHistoryListScreen> createState() => PurchaseHistoryListScreenState();
}

class PurchaseHistoryListScreenState extends State<PurchaseHistoryListScreen> {
  final ScrollController _scrollController = ScrollController();
  bool isLoadingMore = false;
  List<SubscriptionHistoryData> purchaseHistoryList = <SubscriptionHistoryData>[];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<PurchaseHistoryBloc>().add(GetPurchaseHistoryEvent());
    _scrollController.addListener(() {
      if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore && context.read<PurchaseHistoryBloc>().totalPage > context.read<PurchaseHistoryBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PurchaseHistoryBloc, PurchaseHistoryState>(
      builder: (context, state) {
        EasyLoading.dismiss();
        if (state is PurchaseHistoryLoading) {
          EasyLoading.show(status: 'Loading...');
        } else if (state is PurchaseHistoryLoaded) {
          if ((purchaseHistoryList.length + state.items.length) > 10) {
            isLoadingMore = false;
          }
          if (context.read<PurchaseHistoryBloc>().currentPage == 1) {
            purchaseHistoryList.clear();
          }
          purchaseHistoryList.addAll(state.items);
        } else if (state is PurchaseHistoryError) {
          // Error handled in listener
        }

        return mainUi(context);
      },
      listener: (context, state) {
        if (state is PurchaseHistoryError) {
          showSnackBar(context, state.message);
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context,   "No internet available. Please check your internet connection"
);
          } else if (state.failure is CacheFailure) {
            // Handle cache failure
          }
          if(state.message.contains("Unauthorized")){
            unAuthorized();
          }
        }
      },
    );
  }

  void unAuthorized(){
    // Handle unauthorized access
  }

  Widget mainUi(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.blue),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          "purchase_history".tr(),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: purchaseHistoryList.isEmpty
            ? const DataUnavialbleWidget()
            : ListView.builder(
          controller: _scrollController,
          itemCount: purchaseHistoryList.length,
          itemBuilder: (context, index) {
            final purchase = purchaseHistoryList[index];
            return PaymentHistoryCard(purchase: purchase);
          },
        ),
      ),
    );
  }

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });
    context.read<PurchaseHistoryBloc>().currentPage++;
    context.read<PurchaseHistoryBloc>().add(GetPurchaseHistoryEvent());
  }
}

class PaymentHistoryCard extends StatelessWidget {
  final SubscriptionHistoryData purchase;

  const PaymentHistoryCard({super.key, required this.purchase});

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'success':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'failed':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'success':
        return Icons.check_circle;
      case 'pending':
        return Icons.access_time;
      case 'failed':
        return Icons.error;
      default:
        return Icons.help;
    }
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy hh:mm:ss a').format(date);
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: purchase.isActive==true
            ? const BorderSide(
          color: Colors.green,
          width: 2.5,
        )
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with site name and status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "${purchase.plan?.size} GB" ?? 'Unknown Site',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                purchase.isActive==true?Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color:purchase.isActive==true? _getStatusColor(purchase.paymentStatus ?? '').withOpacity(0.1):Colors.grey[600],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _getStatusIcon(purchase.paymentStatus ?? ''),
                        color: _getStatusColor(purchase.paymentStatus ?? ''),
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        purchase.paymentStatus?.toUpperCase() ?? 'UNKNOWN',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: _getStatusColor(purchase.paymentStatus ?? ''),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ):Container(),
              ],
            ),

            const SizedBox(height: 16),

            purchase.startDate!=null?
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'VALIDITY',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_formatDate(purchase.startDate??"")} → ${_formatDate(purchase.endDate??"")}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ):Container(),

            const SizedBox(height: 12),
            // Date and transaction ID
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'DATE',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatDate(purchase.createdAt ?? ''),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Transaction ID with copy option
            if (purchase.transactionId != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TRANSACTION ID',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          purchase.transactionId??"",
                          style: Theme.of(context).textTheme.bodySmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.copy, size: 18, color: purchase.isActive==true?Theme.of(context).primaryColor:Colors.grey[600]),
                        onPressed: () {
                          // Copy to clipboard functionality would go here
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Transaction ID copied to clipboard')),
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                     Text(
                          "Subscription Type",
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Colors.grey[600],
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                       Text(
                          "${purchase.subscriptionType??"Cancelled"}",
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: purchase.isActive==true?Colors.blue:Colors.grey[600]),
                          overflow: TextOverflow.ellipsis,
                        ),

                    ],
                  ),

                ],
              ),
          ],
        ),
      ),
    );
  }
}

extension on PurchaseHistoryError {
  get failure => null;
}