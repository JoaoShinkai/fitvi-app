import 'package:fitvi_app/bindings/exercise_info_binding.dart';
import 'package:fitvi_app/bindings/login_binding.dart';
import 'package:fitvi_app/bindings/new_training_binding.dart';
import 'package:fitvi_app/bindings/profile_binding.dart';
import 'package:fitvi_app/bindings/signup_binding.dart';
import 'package:fitvi_app/bindings/start_training_binding.dart';
import 'package:fitvi_app/bindings/trainings_binding.dart';
import 'package:fitvi_app/pages/ExerciseInfo/exercise_info_page.dart';
import 'package:fitvi_app/pages/Login/login_page.dart';
import 'package:fitvi_app/pages/NewTraining/new_training_page.dart';
import 'package:fitvi_app/pages/Profile/profile_page.dart';
import 'package:fitvi_app/pages/Signup/signup_page.dart';
import 'package:fitvi_app/pages/StartTraining/start_training_page.dart';
import 'package:fitvi_app/pages/Trainings/trainings_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(
        fontFamily: "Inter",
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1abc9c)),
      ),
      initialRoute: '/login',
      getPages: [
        GetPage(
          name: '/login',
          page: () => LoginPage(),
          binding: LoginBinding(),
        ),
        GetPage(
          name: '/signup',
          page: () => SignUpPage(),
          binding: SignupBinding(),
        ),
        GetPage(
          name: '/trainings',
          page: () => TrainingsPage(),
          binding: TrainingsBinding(),
        ),
        GetPage(
          name: '/new-training',
          page: () => NewTrainingPage(),
          binding: NewTrainingBinding(),
        ),
        GetPage(
          name: '/profile',
          page: () => ProfilePage(),
          binding: ProfileBinding(),
        ),
        GetPage(
          name: '/start-training',
          page: () => StartTrainingPage(),
          binding: StartTrainingBinding(),
          transition: Transition.rightToLeft,
        ),
        GetPage(
          name: '/exercise-info',
          page: () => ExerciseInfoPage(),
          binding: ExerciseInfoBinding(),
          transition: Transition.rightToLeft,
        ),
        // GetPage(
        //   name: '/add-exercise',
        //   page: () => AddExercisePage(),
        //   binding: AddExerciseBinding(),
        // ),
      ],
    );
  }
}
