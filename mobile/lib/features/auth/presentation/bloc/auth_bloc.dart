import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../domain/usecases/logout.dart';
import '../../domain/usecases/sign_in.dart';
import '../../domain/usecases/sign_up.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignUp signUpUseCase;
  final SignIn signInUseCase;
  final Logout logoutUseCase;
  final FlutterSecureStorage secureStorage;

  AuthBloc({
    required this.signUpUseCase,
    required this.signInUseCase,
    required this.logoutUseCase,
    required this.secureStorage,
  }) : super(const AuthInitial()) {
    on<SignUpEvent>(_onSignUp);
    on<SignInEvent>(_onSignIn);
    on<LogoutEvent>(_onLogout);
    on<CheckAuthStatusEvent>(_onCheckAuthStatus);
  }

  Future<void> _onSignUp(SignUpEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());

    final result = await signUpUseCase(
      name: event.name,
      email: event.email,
      password: event.password,
      role: event.role,
      grade: event.grade,
    );

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (data) => emit(AuthAuthenticated(
        user: data['user'],
        token: data['token'],
      )),
    );
  }

  Future<void> _onSignIn(SignInEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());

    final result = await signInUseCase(
      email: event.email,
      password: event.password,
    );

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (data) => emit(AuthAuthenticated(
        user: data['user'],
        token: data['token'],
      )),
    );
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());

    final result = await logoutUseCase();

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(const AuthUnauthenticated()),
    );
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final token = await secureStorage.read(key: 'auth_token');

    if (token != null && token.isNotEmpty) {
      // Token exists, validate it by fetching current user
      // For now, we'll emit authenticated state
      // In production, you'd want to validate the token with the backend
      emit(const AuthUnauthenticated()); // Will be properly implemented with getCurrentUser
    } else {
      emit(const AuthUnauthenticated());
    }
  }
}
