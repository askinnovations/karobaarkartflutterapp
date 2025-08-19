import 'dart:convert';
import 'package:flutter_cashfree_pg_sdk/api/cfpayment/cfwebcheckoutpayment.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpaymentgateway/cfpaymentgatewayservice.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfsession/cfsession.dart';
import 'package:flutter_cashfree_pg_sdk/utils/cfenums.dart';
import 'package:http/http.dart' as http;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:karobarkart/app_binding/app_binding.dart';
import 'package:karobarkart/main.dart';
import 'package:karobarkart/screens/main_screen/views/main_screen.dart';
import 'package:karobarkart/utils/app_texts.dart';
import 'package:karobarkart/utils/common_widget.dart';
import 'package:karobarkart/utils/constants.dart';
import 'package:karobarkart/utils/font_styles.dart';

class TokenDashboardScreen extends StatefulWidget {
  final bool? isFromProfile;

  const TokenDashboardScreen({super.key, this.isFromProfile});

  @override
  State<TokenDashboardScreen> createState() => _TokenDashboardScreenState();
}

class _TokenDashboardScreenState extends State<TokenDashboardScreen> {
  int availableTokens = 0; // To store the fetched token count
  bool isLoading = true; // To manage loading state
  @override
  void initState() {
    super.initState();
    _fetchTokenCount(); // Fetch the token count when the screen loads
  }

  Future<void> _fetchTokenCount() async {
    try {
      final count = await fetchDataCount();
      setState(() {
        availableTokens = count; // Update the token count
        isLoading = false; // Stop the loader
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching token count: $e')),
      );
    }
  }

  Future<int> fetchDataCount() async {
    const url = 'https://api.karobaarkart.com/auction/user-all-Order';
    final token =
        "Bearer ${getPreference.read(PrefConstants.loginToken) ?? ""}";

    final headers = {'Authorization': token};
    final response = await http.get(
        Uri.parse('$url?user_id=${kAuthController.userData.value.Id}'),
        headers: headers);
    print("user id - ${kAuthController.userData.value.Id}");

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      if (jsonData['success'] == true && jsonData['data'] is List) {
        return jsonData['data'].length;
      }
    }
    return 0; // Return 0 in case of failure
  }

  Future<Map<String, String>> getHeaders() async {
    return {
      'Content-Type': 'application/json',
      'Authorization':
          "Bearer ${getPreference.read(PrefConstants.loginToken) ?? ""}",
    };
  }

  Future<http.StreamedResponse?> sendRequest({
    required String url,
    required String method,
    required Map<String, String> headers,
    Map<String, dynamic>? body,
  }) async {
    try {
      var request = http.Request(method, Uri.parse(url));
      if (body != null) {
        request.body = json.encode(body);
      }
      request.headers.addAll(headers);
      return await request.send();
    } catch (e) {
      print("Error sending request: $e");
      return null;
    }
  }

  Future<void> initiatePayment(
    String orderId,
    String sessionId,
    Map<String, String> headers,
    BuildContext context,
  ) async {
    var session = CFSessionBuilder()
        .setEnvironment(
            CFEnvironment.SANDBOX) // Use CFEnvironment.PRODUCTION for live
        .setOrderId(orderId)
        .setPaymentSessionId(sessionId)
        .build();

    var cfWebCheckout =
        CFWebCheckoutPaymentBuilder().setSession(session).build();
    var cfPaymentGateway = CFPaymentGatewayService();

    cfPaymentGateway.setCallback(
      (successfulOrderId) async {
        await verifyPayment(successfulOrderId, headers);

        // Navigator.pop(context);

        //   openBottomSheet1();
        Get.back();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Token bought successfully!', // Message text
              style: TextStyle(
                  color: Colors.white), // Customize the text style if needed
            ),
            backgroundColor: Colors.green, // Set a success background color
            behavior:
                SnackBarBehavior.floating, // Make it float above the bottom
            duration: Duration(
                seconds: 3), // Control how long the SnackBar is displayed
            action: SnackBarAction(
              label: 'Undo', // Optional action
              textColor: Colors.white,
              onPressed: () {
                // Handle undo action if applicable
                print('Undo action triggered');
              },
            ),
          ),
        );
        // await showSuccessDialog(context);
      },
      (error, failedOrderId) {
        print(
            "Payment failed: ${error.getMessage()}, Order ID: $failedOrderId");
      },
    );

    cfPaymentGateway.doPayment(cfWebCheckout);
  }

  Future<void> verifyPayment(
      String orderId, Map<String, String> headers) async {
    try {
      final response = await sendRequest(
        url:
            'https://api.karobaarkart.com/auction/auctions-entry-Payment-verify?order_id=$orderId',
        method: 'POST',
        headers: headers,
      );

      if (response != null && response.statusCode == 200) {
        final data = jsonDecode(await response.stream.bytesToString());
        print('Payment verification successful: $data');
      } else {
        print('Failed to verify payment: ${response?.reasonPhrase}');
      }
    } catch (e) {
      print("Error during payment verification: $e");
    }
  }

  Future<void> handlePlaceBid(BuildContext context) async {
    print(
        "This is the id and payment status ${kAuthController.userData.value.Id} ${kAuthController.userData.value.isPaid}");

    var headers = await getHeaders();
    var requestBody = {
      "user_id": kAuthController.userData.value.Id,
    };

    try {
      final response = await sendRequest(
        url: 'https://api.karobaarkart.com/auction/auctions-entry-Payment',
        method: 'GET',
        headers: headers,
        body: requestBody,
      );

      if (response != null && response.statusCode == 200) {
        final data = jsonDecode(await response.stream.bytesToString());
        print("Response data: $data");

        final orderId = data['data']['order_id'];
        final sessionId = data['data']['payment_session_id'];

        await initiatePayment(orderId, sessionId, headers, context);
      } else {
        print('Failed with reason: ${response?.reasonPhrase}');
      }
    } catch (e) {
      print("Error during API call: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        bool isFromProfile = widget.isFromProfile ?? false;
        if (isFromProfile) {
          kAuthController.currentIndex.value = 4;
        } else {
          Get.back();
        }
        Get.offAll(() => const MainScreen());
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            AppTexts.token,
            style: primary14w600(),
          ),
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                bool isFromProfile = widget.isFromProfile ?? false;
                if (isFromProfile) {
                  kAuthController.currentIndex.value = 4;
                } else {
                  Get.back();
                }
                Get.offAll(() => const MainScreen());
              },
              child: const Icon(
                Icons.arrow_back_ios,
                size: 18,
                color: Colors.black,
              ),
            ),
          ),
          elevation: 0,
          titleSpacing: 0,
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 50),
              // Total Tokens Display
              Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.yellow,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.3),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                height: 150,
                width: 150,
                child: isLoading
                    ? CircularProgressIndicator(color: Colors.blue)
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$availableTokens', // Display dynamic count here
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Available Tokens',
                            style:
                                TextStyle(fontSize: 14, color: Colors.blueGrey),
                          ),
                        ],
                      ),
              ),
              SizedBox(height: 70),
              // Single Buy Tokens Button
              InkWell(
                onTap: () async {
                  // Handle Buy Token functionality
                  await handlePlaceBid(context); // Existing functionality
                },
                child: gradientRoundedContainer(
                  title: "Buy Token",
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  height: 38,
                  width: double.infinity,
                  style: white14w500(),
                ),
              ),
              Spacer(),
              // Footer Note
              Text(
                'Tokens are used to bid in auction.',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPurchaseButton(String text) {
    return ElevatedButton(
      onPressed: () {
        // Handle quick purchase
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue, // Use backgroundColor instead of primary
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}
