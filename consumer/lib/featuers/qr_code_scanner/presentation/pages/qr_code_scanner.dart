import 'dart:async';
import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:tmo/core/constant/images.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/entities/Scan_data.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/bloc/qr_code_scanner_bloc.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/bloc/qr_code_scanner_event.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/bloc/qr_code_scanner_state.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/pages/qrcode_scan_site_preview_details.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';

class QRCodeScannerScreen extends StatefulWidget {
  static const String name = "QRCodeScanner";

  const QRCodeScannerScreen({super.key});

  @override
  State<QRCodeScannerScreen> createState() => _QRCodeScannerScreenState();
}

class _QRCodeScannerScreenState extends State<QRCodeScannerScreen>
    with WidgetsBindingObserver {
  bool isScanOpen = true;
  final MobileScannerController mobileScannerController =
      MobileScannerController(
          autoStart: false,
          detectionSpeed: DetectionSpeed.noDuplicates,
        detectionTimeoutMs: 1000
      );
  var scannedCode = "";
  Timer? _debounce;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Finally, start the scanner itself.
    unawaited(mobileScannerController.start());
    // context.read<QRCodeScannerBloc>().add(GetQRCodeScannerEvent());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // If the controller is not ready, do not try to start or stop it.
    // Permission dialogs can trigger lifecycle changes before the controller is ready.
    if (!mobileScannerController.value.hasCameraPermission) {
      return;
    }

    switch (state) {
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        return;
      case AppLifecycleState.resumed:
        unawaited(mobileScannerController.start());
      case AppLifecycleState.inactive:
        unawaited(mobileScannerController.stop());
    }
  }

  @override
  Future<void> dispose() async {
    // Stop listening to lifecycle changes.
    WidgetsBinding.instance.removeObserver(this);
    // Stop listening to the barcode events.
   // unawaited(mobileScannerController.stop());
   //  mobileScannerController.dispose();
    // Dispose the widget itself.
    super.dispose();
    // Finally, dispose of the controller.
    await mobileScannerController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QRCodeScannerBloc, QRCodeScannerState>(
      builder: (context, state) {
        if (state is GetQRCodeScannerSuccess) {
          EasyLoading.dismiss();
        }
        if (state is QRCodeScannerLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...');
        }
        return Scaffold(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            body: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(4),
                    child: Text(
                      context
                              .read<QRCodeScannerBloc>()
                              .editItem
                              ?.photoAlbumName ??
                          "",
                      style: Theme.of(context).textTheme.titleSmall
                          ?.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 12),
                    child: Text(
                      isScanOpen
                          ? "label_scan_qr_code_view_this_section".tr()
                          : "label_to_experience_time_site_scan_qr_code".tr(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall
                          ?.copyWith(fontSize: 16),
                    ),
                  ),
                  25.heightBox,
                  isScanOpen
                      ? Center(
                          child: SizedBox(
                            height: 400,
                            child: Stack(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  height: 400,
                                  child: MobileScanner(
                                    controller: mobileScannerController,
                                    useAppLifecycleState: true,

                                    // onDetect: (capture) {
                                    //   if (_debounce?.isActive ?? false)
                                    //     _debounce?.cancel();
                                    //   ScanData? scanData;
                                    //   _debounce = Timer(const Duration(seconds: 1), () {
                                    //     if (capture
                                    //             .barcodes.first.displayValue !=
                                    //         null) {
                                    //       final code = capture
                                    //           .barcodes.first.displayValue!;
                                    //       try {
                                    //          scanData=ScanData.fromJson(jsonDecode(code));
                                    //         print("Site Id --->${scanData?.siteID}   photo Id -->${scanData?.photoID}");
                                    //
                                    //       setState(() {
                                    //         scannedCode = code;
                                    //       });
                                    //
                                    //       print("${capture.barcodes.first.displayValue}");
                                    //       sandToNextPage(scanData);
                                    //       }catch(e){
                                    //         print("Error parsing QR code: $e");
                                    //         showDialog(
                                    //           context: context,
                                    //           builder: (context) {
                                    //             final isDark = Theme.of(context).brightness == Brightness.dark;
                                    //
                                    //             // Custom colors based on theme mode
                                    //             final bgColor = isDark ? Colors.black : Colors.white;
                                    //             final titleColor = isDark ? Colors.white : Colors.black;
                                    //             final contentColor = isDark ? Colors.white70 : Colors.black87;
                                    //             final buttonColor = isDark ? Colors.lightBlueAccent : Colors.blue;
                                    //
                                    //             return Theme(
                                    //               data: Theme.of(context).copyWith(
                                    //                 dialogBackgroundColor: bgColor,
                                    //               ),
                                    //               child: AlertDialog(
                                    //                 backgroundColor: bgColor,
                                    //                 shape: RoundedRectangleBorder(
                                    //                   borderRadius: BorderRadius.circular(12),
                                    //                 ),
                                    //                 title: Text(
                                    //                   'invalid_qr_code'.tr(),
                                    //                   style: TextStyle(
                                    //                     color: titleColor,
                                    //                     fontSize: 18,
                                    //                     fontWeight: FontWeight.bold,
                                    //                   ),
                                    //                 ),
                                    //                 content: Text(
                                    //                   'invalid_qr_code_message'.tr(),
                                    //                   style: TextStyle(
                                    //                     color: contentColor,
                                    //                     fontSize: 14,
                                    //                   ),
                                    //                 ),
                                    //                 actions: [
                                    //                   TextButton(
                                    //                     onPressed: () => Navigator.pop(context),
                                    //                     child: Text(
                                    //                       'ok'.tr(),
                                    //                       style: TextStyle(
                                    //                         color: buttonColor,
                                    //                         fontSize: 16,
                                    //                         fontWeight: FontWeight.w600,
                                    //                       ),
                                    //                     ),
                                    //                   ),
                                    //                 ],
                                    //               ),
                                    //             );
                                    //           },
                                    //         );
                                    //       }
                                    //     }
                                    //   });
                                    // },

                                    onDetect: (capture) {
                                      final barcode = capture.barcodes.first;
                                      if (barcode.displayValue == null) return;

                                      // Avoid multiple triggers
                                      if (scannedCode == barcode.displayValue) return;

                                      setState(() => scannedCode = barcode.displayValue!);

                                      // Cancel debounce if running
                                      _debounce?.cancel();

                                      // Process immediately on iOS (to avoid delay issue)
                                      if (Theme.of(context).platform == TargetPlatform.iOS) {
                                        _handleScannedCode(scannedCode);
                                      } else {
                                        // Keep debounce for Android (prevents duplicate triggers)
                                        _debounce = Timer(const Duration(seconds: 1), () {
                                          _handleScannedCode(scannedCode);
                                        });
                                      }
                                    },
                                  ),
                                ),
                                // Overlay with 4 gray corners
                                Padding(
                                  padding: const EdgeInsets.all(70.0),
                                  child: CustomPaint(
                                    size: Size.infinite,
                                    painter: ViewfinderPainter(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                  )
                      : Column(
                    children: [
                      80.heightBox,
                      Image.asset(
                        kQrIcon,
                              width: 100,
                              height: 100,
                            ),
                            80.heightBox,
                          ],
                        ),
                  // if (scannedCode.isNotEmpty)
                  //   Padding(
                  //     padding: const EdgeInsets.all(16.0),
                  //     child: Text("label_scan_code".tr(args: [scannedCode])),
                  //   ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () async {
                              context.pop();
                              unawaited(mobileScannerController.stop()) ;
                              mobileScannerController.dispose();
                            },
                            child:  Text(
                              'btn_text_back'.tr(),
                              style: TextStyle(color: Colors.blue),
                            ),
                          ),
                        ]),
                  ),
                ],
              ),
            ));
      },
      listener: (BuildContext context, QRCodeScannerState state) {
        EasyLoading.dismiss();
        if (state is AddQRCodeScannerSuccess) {
        } else if (state is RemoveConnectionSuccess) {
        } else if (state is QRCodeScannerFailure) {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
          showSnackBarNoInternet(context);
          }
        }
      },
    );
  }

  void _handleScannedCode(String code) {
    try {
      final scanData = ScanData.fromJson(jsonDecode(code));
      sandToNextPage(scanData);
    } catch (e) {
      print("Error parsing QR code: $e");
     // _showInvalidQrDialog();
      showDialog(
                  context: context,
                  builder: (context) {
                    final isDark = Theme.of(context).brightness == Brightness.dark;

                    // Custom colors based on theme mode
                    final bgColor = isDark ? Colors.black : Colors.white;
                    final titleColor = isDark ? Colors.white : Colors.black;
                    final contentColor = isDark ? Colors.white70 : Colors.black87;
                    final buttonColor = isDark ? Colors.lightBlueAccent : Colors.blue;

                    return Theme(
                      data: Theme.of(context).copyWith(
                        dialogBackgroundColor: bgColor,
                      ),
                      child: AlertDialog(
                        backgroundColor: bgColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        title: Text(
                          'invalid_qr_code'.tr(),
                          style: TextStyle(
                            color: titleColor,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        content: Text(
                          'invalid_qr_code_message'.tr(),
                          style: TextStyle(
                            color: contentColor,
                            fontSize: 14,
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              'ok'.tr(),
                              style: TextStyle(
                                color: buttonColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }
  }

  // sandToNextPage(ScanData? scanData){
  //   context.pop();
  //   print("  SiteID----> ${scanData?.siteID}");
  //   context.read<QRCodeScannerBloc>().scanData=scanData;
  //   context.pushNamed(QrcodeScanSitePreviewDetails.name, extra: scanData);
  // }
  void sandToNextPage(ScanData? scanData) {
    if (scanData == null || scanData.siteID == null || scanData.photoID == null) {
      showDialog(
        context: context,
        builder: (context) {
          final isDark = Theme.of(context).brightness == Brightness.dark;

          // Custom colors based on theme mode
          final bgColor = isDark ? Colors.black : Colors.white;
          final titleColor = isDark ? Colors.white : Colors.black;
          final contentColor = isDark ? Colors.white70 : Colors.black87;
          final buttonColor = isDark ? Colors.lightBlueAccent : Colors.blue;

          return Theme(
            data: Theme.of(context).copyWith(
              dialogBackgroundColor: bgColor,
            ),
            child: AlertDialog(
              backgroundColor: bgColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              title: Text(
                'invalid_qr_code'.tr(),
                style: TextStyle(
                  color: titleColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: Text(
                'invalid_qr_code_message'.tr(),
                style: TextStyle(
                  color: contentColor,
                  fontSize: 14,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'ok'.tr(),
                    style: TextStyle(
                      color: buttonColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );

      return;
    }

    // Check if this QR code matches the current site
    final currentSiteId = context.read<QRCodeScannerBloc>().editItem?.tmoSiteId;
    if (currentSiteId != null && scanData.siteID != currentSiteId) {
      showDialog(
        context: context,
        builder: (context) {
          final isDark = Theme.of(context).brightness == Brightness.dark;

          // Custom colors based on theme mode
          final bgColor = isDark ? Colors.black : Colors.white;
          final titleColor = isDark ? Colors.white : Colors.black;
          final contentColor = isDark ? Colors.white70 : Colors.black87;
          final buttonColor = isDark ? Colors.lightBlueAccent : Colors.blue;

          return Theme(
            data: Theme.of(context).copyWith(
              dialogBackgroundColor: bgColor,
            ),
            child: AlertDialog(
              backgroundColor: bgColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              title: Text(
                'wrong_qr_code'.tr(),
                style: TextStyle(
                  color: titleColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: Text(
                'wrong_qr_code_message'.tr(),
                style: TextStyle(
                  color: contentColor,
                  fontSize: 14,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'ok'.tr(),
                    style: TextStyle(
                      color: buttonColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );

      return;
    }

    // Proceed to show the details
    context.pop(); // Close the scanner
    context.read<QRCodeScannerBloc>().scanData = scanData;
    context.pushNamed(QrcodeScanSitePreviewDetails.name, extra: scanData);
  }}

class ViewfinderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke;
    final cornerLength = 40.0;

    // Top-left corner
    canvas.drawLine(Offset(0, 0), Offset(cornerLength, 0), paint);
    canvas.drawLine(Offset(0, 0), Offset(0, cornerLength), paint);

    // Top-right corner
    canvas.drawLine(
        Offset(size.width, 0), Offset(size.width - cornerLength, 0), paint);
    canvas.drawLine(
        Offset(size.width, 0), Offset(size.width, cornerLength), paint);

    // Bottom-left corner
    canvas.drawLine(
        Offset(0, size.height), Offset(cornerLength, size.height), paint);
    canvas.drawLine(
        Offset(0, size.height), Offset(0, size.height - cornerLength), paint);

    // Bottom-right corner
    canvas.drawLine(Offset(size.width, size.height),
        Offset(size.width - cornerLength, size.height), paint);
    canvas.drawLine(Offset(size.width, size.height),
        Offset(size.width, size.height - cornerLength), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
