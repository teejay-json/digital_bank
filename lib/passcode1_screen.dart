import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'passcode2_screen.dart'; // Import Passcode2Screen

class Passcode1Screen extends StatelessWidget {
  const Passcode1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF279E96)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () {
              // ✅ Navigate to Passcode2Screen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Passcode2Screen()),
              );
            },
            child: const Text(
              'NEXT',
              style: TextStyle(color: Color(0xFF279E96), fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white,
          height: MediaQuery.of(context).size.height - kToolbarHeight,
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/shield.svg',
                width: 60,
                height: 60,
              ),
              const SizedBox(height: 20),
              const Text(
                'Create Passcode',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              const SizedBox(height: 10),
              const Text(
                'Create a 4 digit account passcode for login and transaction authentication.',
                style: TextStyle(fontSize: 16, color: Colors.black),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: 220,
                  child: PinCodeTextField(
                    length: 4,
                    obscureText: true,
                    animationType: AnimationType.fade,
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.underline,
                      fieldHeight: 50,
                      fieldWidth: 40,
                      activeColor: Colors.black,
                      selectedColor: const Color.fromARGB(255, 49, 150, 126),
                      inactiveColor: Colors.black,
                      fieldOuterPadding: EdgeInsets.zero,
                    ),
                    animationDuration: const Duration(milliseconds: 300),
                    keyboardType: TextInputType.number,
                    onChanged: (value) {},
                    appContext: context,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                '.',
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
