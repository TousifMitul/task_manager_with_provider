
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_with_provider/providers/add_task_provider.dart';
import 'package:task_manager_with_provider/providers/cancelled_task_provider.dart';
import 'package:task_manager_with_provider/providers/completed_task_provider.dart';
import 'package:task_manager_with_provider/providers/edit_task_provider.dart';
import 'package:task_manager_with_provider/providers/email_reset_provider.dart';
import 'package:task_manager_with_provider/providers/new_task_provider.dart';
import 'package:task_manager_with_provider/providers/otp_provider.dart';
import 'package:task_manager_with_provider/providers/progress_task_provider.dart';
import 'package:task_manager_with_provider/providers/reset_password_provider.dart';
import 'package:task_manager_with_provider/providers/sign_in_provider.dart';
import 'package:task_manager_with_provider/providers/sign_up_provider.dart';
import 'package:task_manager_with_provider/providers/task_count_provider.dart';
import 'package:task_manager_with_provider/providers/task_delete_provider.dart';
import 'package:task_manager_with_provider/providers/update_profile_provider.dart';
import 'package:task_manager_with_provider/providers/user_provider.dart';
import 'package:task_manager_with_provider/ui/screens/add_new_task.dart';
import 'package:task_manager_with_provider/ui/screens/forgot_password.dart';
import 'package:task_manager_with_provider/ui/screens/layout.dart';
import 'package:task_manager_with_provider/ui/screens/new_task.dart';
import 'package:task_manager_with_provider/ui/screens/otp_verify.dart';
import 'package:task_manager_with_provider/ui/screens/reset_password.dart';
import 'package:task_manager_with_provider/ui/screens/sign_in.dart';
import 'package:task_manager_with_provider/ui/screens/sign_up.dart';
import 'package:task_manager_with_provider/ui/screens/splash.dart';
import 'package:task_manager_with_provider/ui/screens/update_profile.dart';

class TaskManager extends StatefulWidget {
  const TaskManager({super.key});

  @override
  State<TaskManager> createState() => _TaskManagerState();
}

class _TaskManagerState extends State<TaskManager> {
  @override
  Widget build(BuildContext context) {
    final baseColor = Colors.blue;

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SignInProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => SignUpProvider()),
        ChangeNotifierProvider(create: (_) => NewTaskProvider()),
        ChangeNotifierProvider(create: (_) => TaskCountProvider()),
        ChangeNotifierProvider(create: (_) => CompletedTaskProvider()),
        ChangeNotifierProvider(create: (_) => CancelledTaskProvider()),
        ChangeNotifierProvider(create: (_) => ProgressTaskProvider()),
        ChangeNotifierProvider(create: (_) => AddTaskProvider()),
        ChangeNotifierProvider(create: (_) => TaskDeleteProvider()),
        ChangeNotifierProvider(create: (_)=> EditTaskProvider()),
        ChangeNotifierProvider(create: (_)=> UpdateProfileProvider()),
        ChangeNotifierProvider(create: (_)=> EmailResetProvider()),
        ChangeNotifierProvider(create: (_)=> OtpPinVerificationProvider()),
        ChangeNotifierProvider(create: (_)=> ResetPasswordProvider())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          // ------------ Color Scheme ------------
          colorScheme: ColorScheme.light(
            primary: baseColor,
            secondary: Colors.grey.shade700,
            surface: Colors.white,
            onPrimary: Colors.white,
            onSecondary: Colors.white,
          ),

          // ------------ AppBar Theme ------------
          appBarTheme: AppBarTheme(
            backgroundColor: baseColor,
            foregroundColor: Colors.white,
            titleTextStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
            elevation: 2,
          ),

          // ------------ Input Field Theme ------------
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 12,
            ),
            hintStyle: TextStyle(fontSize: 14, color: Colors.grey.shade500),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),

          // ------------ Button Theme ------------
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              backgroundColor: baseColor,
              foregroundColor: Colors.white,
              fixedSize: const Size(double.maxFinite, 45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // ------------ Text Theme ------------
          textTheme: const TextTheme(
            bodyLarge: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            bodyMedium: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
            bodySmall: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Colors.black54,
            ),
            titleMedium: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            titleSmall: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
        ),

        // ------------ Routes ------------
        routes: {
          SplashScreen.name: (_) => const SplashScreen(),
          MainLayoutScreen.name: (_) => const MainLayoutScreen(),
          ForgetPasswordEmail.name: (_) => const ForgetPasswordEmail(),
          SignInScreen.name: (_) => const SignInScreen(),
          ForgetPasswordOtpVerificationScreen.name: (_) =>
          const ForgetPasswordOtpVerificationScreen(),
          ResetPasswordScreen.name: (_) => const ResetPasswordScreen(),
          SignUpScreen.name: (_) => const SignUpScreen(),
          AddNewTaskScreen.name: (_) => const AddNewTaskScreen(),
          NewTaskScreen.name: (_) => const NewTaskScreen(),
          UpdateProfileScreen.name: (_) => const UpdateProfileScreen(),
        },

        initialRoute: SplashScreen.name,
      ),
    );
  }
}
