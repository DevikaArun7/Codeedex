import 'package:codeedex_app_flutter/Screens/home_screen.dart';
import 'package:codeedex_app_flutter/Services/api_services.dart';
import 'package:flutter/material.dart';

class OtpScreen extends StatefulWidget {
  final String phoneNumber;

  const OtpScreen({super.key, required this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpController = TextEditingController();
  final ApiService apiService = ApiService();

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.15),

              Center(
                child: Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    color: Colors.grey[200],
                  ),
                  child: const Icon(Icons.messenger, size: 40),
                ),
              ),

              const SizedBox(height: 30),

              const Text("Enter the 4-digit code",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Text("We've sent a verification code to",
                  style: TextStyle(fontSize: 15, color: Colors.grey)),
              const Text("+919876543***",
                  style: TextStyle(fontSize: 15, color: Colors.grey)),

              const SizedBox(height: 40),

              SizedBox(
                width: screenWidth * 0.8,
                child: TextField(
                  controller: otpController,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  decoration: InputDecoration(
                    hintText: 'Enter OTP',
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.12),

              const Row(
                children: [
                  Text("       By continuing, you agree to our",
                      style: TextStyle(fontSize: 12)),
                  Text(" T&C ",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 12)),
                  Text("and ", style: TextStyle(fontSize: 12)),
                  Text("privacy Policy",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 12)),
                ],
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: screenWidth * 0.83,
                height: 50,
                child: ElevatedButton(
                  onPressed: () async {
                    String otp = otpController.text.trim();

                    if (otp != '123456') {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Invalid OTP')),
                      );
                      return;
                    }

                    try {
                      String token = await apiService.verifyOtp(
                        widget.phoneNumber,
                        otp,
                      );

                      print('Token: $token');

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HomeScreen(token: token),
                        ),
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('OTP verification failed: $e')),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 79, 195, 185),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}