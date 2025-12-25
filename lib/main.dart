import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_wan_project/Color/app_colors.dart';
import 'package:task_wan_project/cubit/auth/auth_cubit.dart';
import 'package:task_wan_project/cubit/signup/sign_up_cubit.dart';
import 'package:task_wan_project/firebase_options.dart';
import 'package:task_wan_project/screens/auth/log_in.dart';
import 'package:task_wan_project/screens/auth/sign_up.dart';
import 'package:task_wan_project/screens/onboarding/1.dart';
import 'package:task_wan_project/screens/splash/splash_screen.dart';

void main()async {
 WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => SignUpCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
     theme: ThemeData(
      primaryColor: AppColors.primaryColor
     ),
      home:  SplashScreen(),
    );
  }
}
