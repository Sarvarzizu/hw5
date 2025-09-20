part of 'auth_bloc.dart';

class AuthState {
  final bool loading;
  final bool registerSuccess;
  final String? error;

  AuthState({
    this.loading = false,
    this.registerSuccess = false,
    this.error,
  });

  AuthState copyWith({
    bool? loading,
    bool? registerSuccess,
    String? error,
  }) {
    return AuthState(
      loading: loading ?? this.loading,
      registerSuccess: registerSuccess ?? this.registerSuccess,
      error: error,
    );
  }
}
