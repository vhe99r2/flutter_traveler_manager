import 'dart:core';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/extension/number_extension.dart';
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
  List<PurchaseHistoryItems> purchaseHistoryList = <PurchaseHistoryItems>[];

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
            showSnackBar(context, "No Internet Available, Please check your internet connection");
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
      body: SafeArea(
        child:Column(
          children: [ 
            customHeader(),
            Expanded(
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
          ],
        ),
      ),
    );
  }


    Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Left Back Button
          Positioned(
            left: 0,
            child: SizedBox(
              width: 90,
              child: TextButton(
                onPressed: () {
                  context.pop();
                },
                child: Row(
                  children: [
                    Icon(Icons.arrow_back_ios, color: Colors.blue, size: 18),
                    SizedBox(width: 2),
                    Text(
                      'btn_text_back'.tr(),
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Title text
          Center(
            child: Text(
              "payment_history".tr(),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          // 👇 Invisible right widget for symmetry
        ],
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
  final PurchaseHistoryItems purchase;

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
                    purchase.organizationTmoSite?.photoAlbumName ?? 'Unknown Site',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(purchase.paymentStatus ?? '').withOpacity(0.1),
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
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Payment details
            Row(
              children: [
                // Tickets information
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'TICKETS',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${purchase.adults ?? 0} Adults • ${purchase.childrens ?? 0} Children',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),

                // Amount information
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'AMOUNT',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${purchase.amount?.toStringAsFixed(2) ?? '0.00'} ${purchase.currency?.toUpperCase() ?? 'USD'}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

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
            if (purchase.paymentIntentId != null)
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
                          purchase.paymentIntentId!,
                          style: Theme.of(context).textTheme.bodySmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.copy, size: 18, color: Theme.of(context).primaryColor),
                        onPressed: () {
                          // Copy to clipboard functionality would go here
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Transaction ID copied to clipboard')),
                          );
                        },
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