import 'package:flutter/material.dart';
// import 'package:flutter_stripe/flutter_stripe.dart';

class StripePaymentHandle {
  Map<String, dynamic>? paymentIntent;

  Future<void> stripeMakePayment(String clientSecret) async {
    try {

      // await Stripe.instance
      //     .initPaymentSheet(
      //         paymentSheetParameters: SetupPaymentSheetParameters(
      //             billingDetails: BillingDetails(
      //                 name: 'Ravi shankar kumar',
      //                 email: 'ravi28@yopmail.com',
      //                 phone: '8427390388',
      //                 address: Address(
      //                     city: 'mohali',
      //                     country: 'india',
      //                     line1: 'sector 67, mohali',
      //                     line2: 'de',
      //                     postalCode: "160065",
      //                 state: 'punjab')),
      //             paymentIntentClientSecret: clientSecret, //Gotten from payment intent
      //             style: ThemeMode.dark,
      //             merchantDisplayName: 'Ravi ', ))
      //     .then((value) {});
      //
      // //STEP 3: Display Payment sheet
      // displayPaymentSheet();
    } catch (e) {
      print( "errror"+  e.toString());
    //  Fluttertoast.showToast(msg: e.toString());
    }
  }

  displayPaymentSheet() async {
    try {
      // 3. display the payment sheet.
 //     await Stripe.instance.presentPaymentSheet();

    //  Fluttertoast.showToast(msg: 'Payment succesfully completed');
    } on Exception catch (e) {
      // if (e is StripeException) {
      //  // Fluttertoast.showToast(msg: 'Error from Stripe: ${e.error.localizedMessage}');
      // } else {
      //  // Fluttertoast.showToast(msg: 'Unforeseen error: ${e}');
      // }
    }
  }



//calculate Amount
  calculateAmount(String amount) {
    final calculatedAmount = (int.parse(amount)) * 100;
    return calculatedAmount.toString();
  }
}