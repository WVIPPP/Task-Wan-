import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_wan_project/Color/app_colors.dart';
import 'package:task_wan_project/screens/auth/log_in.dart';
import 'package:task_wan_project/widgets/conatinerwidget.dart';

class OnBoarding3 extends StatelessWidget {
  const OnBoarding3({super.key});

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
              child: BounceInDown(
                delay: Duration(milliseconds: 800),
                from: 400,
                child: Image.asset(
                  'assets/images/message.png',
                  height: 260,
                  width: 319,
                ),
              ),
            ),
            SizedBox(height: 24),
            FadeInLeft(
              delay: Duration(milliseconds: 970),
              from: 400,
              child: Text(
                "Reminder Notification",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 24),
            SlideInRight(
              delay: Duration(milliseconds: 1100),
              from: 600,
              child: Align(
                child: Text(
                  "The advantage of this application is that it also provides reminders for you so you don't forget to keep doing your assignments well and according to the time you have set",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            SizedBox(height: 122),
            SlideInUp(
              delay: Duration(milliseconds: 1300),
              from: 300,
              child: InkWell(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LogIn()),
                  );
                },
                child: ContainerGetStaryedWidet(text: "Get Started",),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
