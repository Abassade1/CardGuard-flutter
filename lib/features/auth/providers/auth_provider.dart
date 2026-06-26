import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AuthStatus { unauthenticated, loading, authenticated }

class AuthState {
  const AuthState({
    this.status = AuthStatus.unauthenticated,
    this.email,
    this.displayName,
    this.avatarUrl,
    this.errorMessage,
  });

  final AuthStatus status;
  final String? email;
  final String? displayName;
  final String? avatarUrl;
  final String? errorMessage;

  AuthState copyWith({
    AuthStatus? status,
    String? email,
    String? displayName,
    String? avatarUrl,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      errorMessage: errorMessage,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  Future<bool> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    String? phone,
    String? referralCode,
  }) async {
    state = state.copyWith(status: AuthStatus.loading);
    await Future<void>.delayed(const Duration(seconds: 1));

    if (email.isEmpty || password.length < 8) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        errorMessage: 'Invalid email or password too short.',
      );
      return false;
    }

    state = AuthState(
      status: AuthStatus.authenticated,
      email: email,
      displayName: '$firstName $lastName',
    );
    return true;
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(status: AuthStatus.loading);
    await Future<void>.delayed(const Duration(seconds: 1));

    if (email.isEmpty || password.isEmpty) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        errorMessage: 'Please enter your email and password.',
      );
      return false;
    }

    state = AuthState(
      status: AuthStatus.authenticated,
      email: email,
      displayName: email.split('@').first,
    );
    return true;
  }

  Future<bool> loginWithGoogle() async {
    state = state.copyWith(status: AuthStatus.loading);
    await Future<void>.delayed(const Duration(seconds: 1));

    state = const AuthState(
      status: AuthStatus.authenticated,
      email: 'user@gmail.com',
      displayName: 'Google User',
    );
    return true;
  }

  Future<bool> sendPasswordReset(String email) async {
    await Future<void>.delayed(const Duration(seconds: 1));
    return email.contains('@');
  }

  Future<bool> resetPassword(String newPassword) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return newPassword.length >= 8;
  }

  void logout() {
    state = const AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);

final onboardingSeenProvider = StateProvider<bool>((ref) => false);
