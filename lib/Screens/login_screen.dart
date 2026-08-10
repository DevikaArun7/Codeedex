import 'package:codeedex_app_flutter/Screens/otp_screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();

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
                  child: const Icon(Icons.call_outlined, size: 40),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Enter your mobile number",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const Text(
                "We'll send you a OTP to this mobile number",
                style: TextStyle(fontSize: 15, color: Colors.grey),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: screenWidth * 0.8,
                child: TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Enter Phone Number',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.28),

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
                  onPressed: () {
                    String phone = phoneController.text.trim();

                    if (phone != '9876543210') {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter the registered phone number'),
                        ),
                      );
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OtpScreen(phoneNumber: phone),
                      ),
                    );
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