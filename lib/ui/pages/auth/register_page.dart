import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jerdesh/bloc/auth_bloc.dart';
import 'package:jerdesh/ui/pages/auth/login_page.dart';
import 'package:jerdesh/ui/widget/button.dart';
import 'package:jerdesh/ui/widget/labeled_text_field.dart';
import 'package:jerdesh/ui/widget/route.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    context.read<AuthBloc>().add(AuthInitEvent());
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
          child: Column(
            children: [
              Spacer(flex: 1),
              Text(
                'Добро пожаловать',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 8),
              Text(
                'Зарегистрируйтесь, чтобы использовать все функции сайта',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
              LabeledTextField(
                label: '',
                hint: 'Имя',
                controller: nameController,
              ),
              LabeledTextField(
                label: '',
                hint: 'Номер телефона',
                controller: phoneController,
                isPhone: true,
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(value: false, onChanged: (_) {}),
                  Expanded(
                    child: Text(
                      'Я принимаю условия пользовательского соглашения и политики конфиденциальности',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Button(
                text: 'Зарегистрироваться',
                onTap: () {
                  context.read<AuthBloc>().add(
                    AuthRegisterEvent(
                      name: nameController.text,
                      phone: phoneController.text,
                    ),
                  );
                },
              ),
              Spacer(flex: 2),
              RichText(
                text: TextSpan(
                  text: 'Уже есть аккаунт?',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                  children: [
                    TextSpan(
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          MRoute.replace(context, LoginPage());
                        },
                      text: ' Войдите',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
