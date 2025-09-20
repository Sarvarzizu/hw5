part of 'auth_bloc.dart';

abstract class AuthEvent {}

class AuthInitEvent extends AuthEvent {}

class AuthRegisterEvent extends AuthEvent {
  final String name;
  final String phone;

  AuthRegisterEvent({required this.name, required this.phone});
}
