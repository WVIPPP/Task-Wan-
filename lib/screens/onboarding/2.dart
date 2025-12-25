import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_wan_project/Color/app_colors.dart';
import 'package:task_wan_project/screens/onboarding/3.dart';
import 'package:task_wan_project/widgets/conatinerwidget.dart';

class OnBoarding2 extends StatelessWidget {
  const OnBoarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: SlideInDown(
                delay: Duration(milliseconds: 800),
                 from: 400,
                child: Image.asset(
                  'assets/images/invest.png',
                  height: 260,
                  width: 319,
                ),
              ),
            ),
            SizedBox(height: 24),
            SlideInRight(
              from: 400,
              delay: Duration(milliseconds: 970),
              child: Text(
                "Increase Work Effectiveness",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 24),
            SlideInRight(
              from: 600,
              delay: Duration(milliseconds: 1100),
              child: Align(
                child: Text(
                  "Time management and the determination of more important tasks will give your job statistics better and always improve",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            SizedBox(height: 122),
            BounceInUp(
              delay: Duration(milliseconds: 1300),
              child: InkWell(onTap: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> OnBoarding3()), );
              },child: ContainerGetStaryedWidet(text: "Get Started",)),
            ),
          ],
        ),
      ),
    );
  }
}
