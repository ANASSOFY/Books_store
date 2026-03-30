import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../auth/create_new_password_screen.dart';
import '../auth/forgot_password_screen.dart';
import '../auth/login_screen.dart';
import '../auth/otp_screen.dart';
import '../auth/password_success_screen.dart';
import '../auth/register_screen.dart';
import '../logic/auth_flow_cubit.dart';
import 'main_layout.dart';
import 'splash_screen.dart';
import 'welcome_screen.dart';

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthFlowCubit, AuthFlowState>(
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: switch (state.step) {
            AuthStep.splash => const SplashScreen(),
            AuthStep.welcome => const WelcomeScreen(),
            AuthStep.login => const LoginScreen(),
            AuthStep.register => const RegisterScreen(),
            AuthStep.forgotPassword => const ForgotPasswordScreen(),
            AuthStep.otp => const OtpScreen(),
            AuthStep.createNewPassword => const CreateNewPasswordScreen(),
            AuthStep.passwordChanged => const PasswordSuccessScreen(),
            AuthStep.home => const MainLayout(),
          },
        );
      },
    );
  }
}
