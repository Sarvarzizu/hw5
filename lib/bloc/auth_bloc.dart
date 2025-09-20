import 'package:bloc/bloc.dart';
import 'package:jerdesh/repository/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  late AuthRepository _authRepository;

  AuthBloc() : super(AuthState()) {
    _authRepository = AuthRepository();

    on<AuthInitEvent>(_init);
    on<AuthRegisterEvent>(_register);
  }

  Future<void> _init(AuthInitEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(loading: true));
  }

  Future<void> _register(AuthRegisterEvent event, emit) async {
    emit(state.copyWith(loading: true));
    var success = await _authRepository.register(event.name, event.phone);
    emit(state.copyWith(loading: false, registerSuccess: success));
  }
}
