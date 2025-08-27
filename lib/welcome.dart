import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:particles_flutter/component/particle/particle.dart';
import 'package:particles_flutter/particles_engine.dart';
import 'package:project_x/login.dart';
import 'package:project_x/onboarding.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(title: const Text('Onboarding Example')),
      body: Stack(
        children: [
          // Background bubbles everywhere
          Particles(
            awayRadius: 150,
            particles: createParticles(),

            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            onTapAnimation: true,
            awayAnimationDuration: const Duration(milliseconds: 100),
            awayAnimationCurve: Curves.linear,
            enableHover: true,
            hoverRadius: 90,
            connectDots: false,
          ),
          // Positioned(
          //   top: 50,
          //   left: 20,
          //   child: Image.asset('assets/images/b1.png', width: 60),
          // ),
          // Positioned(
          //   top: 70,
          //   left: 150,
          //   child: Image.asset('assets/images/b1.png', width: 60),
          // ),
          // Positioned(
          //   top: 10,
          //   left: 200,
          //   child: Image.asset('assets/images/b1.png', width: 60),
          // ),
          // Positioned(
          //   top: 150,
          //   right: 40,
          //   child: Image.asset('assets/images/b1.png', width: 80),
          // ),
          // Positioned(
          //   top: 150,
          //   right: 40,
          //   child: Image.asset('assets/images/b1.png', width: 80),
          // ),
          // Positioned(
          //   top: 170,
          //   right: 200,
          //   child: Image.asset('assets/images/b1.png', width: 80),
          // ),
          // Positioned(
          //   top: 200,
          //   right: 300,
          //   child: Image.asset('assets/images/b1.png', width: 80),
          // ),
          // Positioned(
          //   top: 200,
          //   right: 100,
          //   child: Image.asset('assets/images/b1.png', width: 80),
          // ),
          // Positioned(
          //   top: 300,
          //   right: 100,
          //   child: Image.asset('assets/images/b1.png', width: 80),
          // ),
          // Positioned(
          //   bottom: 100,
          //   left: 80,
          //   child: Image.asset('assets/images/b1.png', width: 70),
          // ),
          // Positioned(
          //   bottom: 50,
          //   right: 20,
          //   child: Image.asset('assets/images/b1.png', width: 50),
          // ),
          // Positioned(
          //   bottom: 100,
          //   right: 70,
          //   child: Image.asset('assets/images/b1.png', width: 50),
          // ),
          // Positioned(
          //   bottom: 280,
          //   right: 90,
          //   child: Image.asset('assets/images/b1.png', width: 50),
          // ),
          // Positioned(
          //   bottom: 160,
          //   right: 20,
          //   child: Image.asset('assets/images/b1.png', width: 50),
          // ),
          // Positioned(
          //   bottom: 150,
          //   right: 300,
          //   child: Image.asset('assets/images/b1.png', width: 50),
          // ),
          // Positioned(
          //   bottom: 300,
          //   right: 300,
          //   child: Image.asset('assets/images/b1.png', width: 50),
          // ),
          // Positioned(
          //   bottom: 200,
          //   right: 200,
          //   child: Image.asset('assets/images/b1.png', width: 50),
          // ),
          // Positioned(
          //   bottom: 450,
          //   right: 200,
          //   child: Image.asset('assets/images/b1.png', width: 50),
          // ),
          // Your content in center
          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'PROJECT X',
                  style: GoogleFonts.redHatDisplay(
                    fontWeight: FontWeight.bold,
                    fontSize: 40,
                  ),
                ),

                const SizedBox(height: 20),
                //        Image.asset('assets/images/b1.png', width: 100),
              ],
            ),
          ),
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Onboarding()),
                  );
                },
                child: Container(
                  width: 200,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 147, 120, 255),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      'Discover the platform',
                      style: GoogleFonts.publicSans(),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('You have an account?', style: GoogleFonts.publicSans()),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginView()),
                    );
                  },
                  child: Text(
                    ' Log-in',
                    style: GoogleFonts.publicSans(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

List<Particle> createParticles() {
  var rng = Random();
  List<Particle> particles = [];
  for (int i = 0; i < 140; i++) {
    particles.add(
      Particle(
        color: Color.fromARGB(255, 147, 120, 255).withOpacity(0.6),
        size: rng.nextDouble() * 10,
        velocity: Offset(
          rng.nextDouble() * 30 * randomSign(),
          rng.nextDouble() * 30 * randomSign(),
        ),
      ),
    );
  }
  return particles;
}

double randomSign() {
  var rng = Random();
  return rng.nextBool() ? 1 : -1;
}
