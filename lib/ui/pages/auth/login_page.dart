import 'package:flutter/material.dart';
import 'package:jerdesh/ui/pages/auth/register_page.dart';
import 'package:jerdesh/ui/widget/button.dart';
import 'package:jerdesh/ui/widget/labeled_text_field.dart';
import 'package:jerdesh/ui/widget/route.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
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
                'Введите данные для входа в аккаунт',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
              LabeledTextField(
                label: '',
                hint: 'Номер телефона',
                controller: TextEditingController(),
                isPhone: true,
              ),
              LabeledTextField(
                label: '',
                hint: 'Пароль',
                controller: TextEditingController(),
                isPassword: true,
              ),
              SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Забыли пароль?',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              SizedBox(height: 24),
              Button(
                text: 'Войти',
                onTap: () {},
              ),
              Spacer(flex: 2),
              RichText(
                text: TextSpan(
                  text: 'Еще нет аккаунта?',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                  children: [
                    WidgetSpan(
                      child: InkWell(
                        onTap: () {
                          MRoute.replace(context, RegisterPage());
                        },
                        child: Text(
                          ' Регистрация',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.blue,
                          ),
                        ),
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
