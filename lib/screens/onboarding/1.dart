import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_wan_project/Color/app_colors.dart';
import 'package:task_wan_project/screens/onboarding/2.dart';
import 'package:task_wan_project/widgets/conatinerwidget.dart';

class OnBoarding1 extends StatelessWidget {
  const OnBoarding1({super.key});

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
                from: 400,

                delay: Duration(milliseconds: 800),
                child: Image.asset(
                  'assets/images/robo.png',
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
                
                "Easy Time Management",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 24),
            SlideInLeft(
              from: 600,
              delay: Duration(milliseconds: 1100),
              child: Align(
                child: Text(
                  "With management based on priority and daily tasks, it will give you convenience in managing and determining the tasks that must be done first ",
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
              from: 300,
              delay: Duration(milliseconds: 1500),
              child: InkWell(
                onTap: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> OnBoarding2()), );
                },
                child: ContainerGetStaryedWidet(text: "Get Started",)),
            ),
          ],
        ),
      ),
    );
  }
}
