import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

enum AuthStep {
  splash,
  welcome,
  login,
  register,
  forgotPassword,
  otp,
  createNewPassword,
  passwordChanged,
  home,
}

class AuthFlowState {
  const AuthFlowState({
    required this.step,
    this.email = '',
    this.error,
    this.isLoading = false,
  });

  final AuthStep step;
  final String email;
  final String? error;
  final bool isLoading;

  AuthFlowState copyWith({
    AuthStep? step,
    String? email,
    String? error,
    bool clearError = false,
    bool? isLoading,
  }) {
    return AuthFlowState(
      step: step ?? this.step,
      email: email ?? this.email,
      error: clearError ? null : (error ?? this.error),
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class AuthFlowCubit extends Cubit<AuthFlowState> {
  AuthFlowCubit() : super(const AuthFlowState(step: AuthStep.splash));
  Timer? _splashTimer;

  void startSplashTimer() {
    _splashTimer?.cancel();
    _splashTimer = Timer(const Duration(seconds: 2), () {
      if (!isClosed) {
        emit(state.copyWith(step: AuthStep.welcome, clearError: true));
      }
    });
  }

  void goTo(AuthStep step) {
    emit(state.copyWith(step: step, clearError: true));
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    if (email.isEmpty || password.isEmpty) {
      emit(state.copyWith(error: 'Please fill all fields.'));
      return;
    }
    emit(state.copyWith(isLoading: true, clearError: true));
    await Future<void>.delayed(const Duration(milliseconds: 700));
    emit(state.copyWith(step: AuthStep.home, isLoading: false, email: email));
  }

  Future<void> register({
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    if (username.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      emit(state.copyWith(error: 'Please fill all fields.'));
      return;
    }
    if (password != confirmPassword) {
      emit(state.copyWith(error: 'Passwords do not match.'));
      return;
    }
    emit(state.copyWith(isLoading: true, clearError: true));
    await Future<void>.delayed(const Duration(milliseconds: 700));
    emit(state.copyWith(step: AuthStep.login, isLoading: false));
  }

  Future<void> sendResetCode(String email) async {
    if (email.isEmpty) {
      emit(state.copyWith(error: 'Please enter your email.'));
      return;
    }
    emit(state.copyWith(isLoading: true, clearError: true));
    await Future<void>.delayed(const Duration(milliseconds: 700));
    emit(
      state.copyWith(
        step: AuthStep.otp,
        isLoading: false,
        email: email,
      ),
    );
  }

  void verifyOtp(String code) {
    if (code.length != 5) {
      emit(state.copyWith(error: 'Enter 5 digits code.'));
      return;
    }
    if (code != '55555') {
      emit(state.copyWith(error: 'Incorrect code, try 55555.'));
      return;
    }
    emit(state.copyWith(step: AuthStep.createNewPassword, clearError: true));
  }

  void saveNewPassword(String password, String confirmPassword) {
    if (password.isEmpty || confirmPassword.isEmpty) {
      emit(state.copyWith(error: 'Please fill all fields.'));
      return;
    }
    if (password != confirmPassword) {
      emit(state.copyWith(error: 'Passwords do not match.'));
      return;
    }
    emit(state.copyWith(step: AuthStep.passwordChanged, clearError: true));
  }

  @override
  Future<void> close() {
    _splashTimer?.cancel();
    return super.close();
  }
}
