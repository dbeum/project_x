import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:project_x/home.dart';
import 'package:project_x/login.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  // final _introKey = GlobalKey<IntroductionScreenState>();
  // String _status = 'Waiting...';

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: "",
          bodyWidget: Center(
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                // Text(
                //   "Project X",
                //   style: GoogleFonts.publicSans(
                //     fontSize: 20,
                //     fontWeight: FontWeight.w600,
                //   ),
                // ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                Image.asset(
                  'assets/images/illn.png',
                  height: MediaQuery.of(context).size.height * 0.5,
                ),
                //   SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                Text(
                  "Find local projects that match your skills\n Make money while working on awesome projects",
                  style: GoogleFonts.publicSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        PageViewModel(
          title: "",
          bodyWidget: Center(
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                // Text(
                //   "Project X",
                //   style: GoogleFonts.publicSans(
                //     fontSize: 20,
                //     fontWeight: FontWeight.w600,
                //   ),
                // ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                Image.asset(
                  'assets/images/lup.png',
                  height: MediaQuery.of(context).size.height * 0.5,
                ),
                //   SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                Text(
                  "Work hard and level up! \n Enjoy your progess!",
                  style: GoogleFonts.publicSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],

      // Dots at bottom
      dotsDecorator: const DotsDecorator(
        size: Size(10.0, 10.0),
        activeSize: Size(22.0, 10.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),

      // Buttons
      showSkipButton: false,
      skip: const Text("Skip"),
      next: const Icon(Icons.arrow_forward),
      done: const Text("Done", style: TextStyle(fontWeight: FontWeight.w600)),

      // On Done
      onDone: () {
        // Go to Home or Login
        Navigator.of(
          context,
        ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginView()));
      },
    );
  }
}
