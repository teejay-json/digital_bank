import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dashboard_screen.dart';

class Passcode3Screen extends StatefulWidget {
  const Passcode3Screen({super.key});

  @override
  State<Passcode3Screen> createState() => _Passcode3ScreenState();
}

class _Passcode3ScreenState extends State<Passcode3Screen> {
  @override
  void initState() {
    super.initState();

    // Navigate after 5 seconds with slide animation
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const DashboardScreen(),
          transitionsBuilder: (_, animation, __, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.ease;

            final tween = Tween(begin: begin, end: end)
                .chain(CurveTween(curve: curve));

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 20.0), // Reduced from 60
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Color(0xFF279E96)),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(height: 20), // Reduced from 40
              SvgPicture.asset(
                'assets/shield.svg',
                width: 60,
                height: 60,
                colorFilter: const ColorFilter.mode(
                  Colors.teal,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(height: 20), // Reduced from 24
              const Text(
                "You're all set",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10), // Reduced from 12
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.0),
                child: Text(
                  "Your digital account is ready. Proceed to your dashboard to explore a world of unlimited possibilities.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 40), // Replaces Spacer()
              const Padding(
                padding: EdgeInsets.only(bottom: 24.0),
                child: Text(
                  "",
                  style: TextStyle(
                    color: Colors.black38, // Adjusted for visibility
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
