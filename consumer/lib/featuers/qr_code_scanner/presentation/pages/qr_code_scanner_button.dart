// import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/constant/images.dart';
import 'package:tmo/core/extension/color_code_extension.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/bloc/qr_code_scanner_bloc.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/bloc/qr_code_scanner_event.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/bloc/qr_code_scanner_state.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/pages/qr_code_scanner.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';

class QRCodeScannerButtonScreen extends StatefulWidget {
  static const String name = "QRCodeScannerButtonScreen";

  const QRCodeScannerButtonScreen({super.key});

  @override
  State<QRCodeScannerButtonScreen> createState() =>
      _QRCodeScannerButtonScreenState();
}

class _QRCodeScannerButtonScreenState extends State<QRCodeScannerButtonScreen> {
  bool isScanOpen = false;
  bool _isFirstTime = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (_isFirstTime) {
      if(context.read<QRCodeScannerBloc>().editItem?.albumLocation == 0)
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showTravelSafetyDialog(context);
      });
      _isFirstTime = false;
    }
    // context.read<QRCodeScannerBloc>().add(GetQRCodeScannerEvent());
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
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            '${context.read<QRCodeScannerBloc>().editItem?.photoAlbumName ?? ""}',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 15),
                          Text(
                            "label_to_experience_time_site_scan_qr_code".tr(),
                            // style: TextStyle(color: Colors.grey),
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                  fontSize: 18,
                                ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(
                            height: 300,
                            child: Center(
                              child: IconButton(
                                icon: SvgPicture.asset(
                                  kQrIcon,
                                  height: 125,
                                  width: 125,
                                ),
                                onPressed: () {},
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: TextButton(
                              onPressed: () {
                                context.pushNamed(QRCodeScannerScreen.name,
                                    extra: context
                                        .read<QRCodeScannerBloc>()
                                        .editItem);
                              },
                              style: TextButton.styleFrom(
                                backgroundColor: HexColor.fromHex("#235DE3"),
                                minimumSize: const Size(double.infinity, 50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      10), // Set corner radius here
                                ),
                              ),
                              child: Text(
                                'label_scan_qr_code'.tr(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(color: Colors.white),
                              ),
                            ),
                          ),
                        ]),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () async {
                              context.pop();
                            },
                            child: Text(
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
  void showTravelSafetyDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: const Text("Travel Safely!"),
          content: const Text("\nPlease obey all traffic laws and signals when driving, walking, or taking public transportation.\n\n"
              "Be aware of your surroundings and be mindful of pedestrians, cyclists, and other vehicles.\n\n"
              "Your safety is our priority.\n"
              "Travel responsibly!",textAlign: TextAlign.start,style: TextStyle(fontWeight: FontWeight.w400),),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("OK",style: TextStyle(color: Colors.blue),),
            ),
          ],
        );
      },
    );
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }
}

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
