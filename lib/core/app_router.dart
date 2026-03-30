import 'package:flutter/material.dart';

import '../auth/create_new_password_screen.dart';
import '../auth/forgot_password_screen.dart';
import '../auth/login_screen.dart';
import '../auth/otp_screen.dart';
import '../auth/password_success_screen.dart';
import '../auth/register_screen.dart';
import '../screen/main_layout.dart';
import '../screen/splash_screen.dart';
import '../screen/welcome_screen.dart';

class AppRouter {
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgot = '/forgot';
  static const String otp = '/otp';
  static const String reset = '/reset';
  static const String changed = '/changed';
  static const String home = '/home';

  static Map<String, WidgetBuilder> get routes => {
        splash: (_) => const SplashScreen(),
        welcome: (_) => const WelcomeScreen(),
        login: (_) => const LoginScreen(),
        register: (_) => const RegisterScreen(),
        forgot: (_) => const ForgotPasswordScreen(),
        otp: (_) => const OtpScreen(),
        reset: (_) => const CreateNewPasswordScreen(),
        changed: (_) => const PasswordSuccessScreen(),
        home: (_) => const MainLayout(),
      };
}
