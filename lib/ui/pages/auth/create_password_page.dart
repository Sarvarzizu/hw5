import 'package:flutter/material.dart';
import 'package:jerdesh/ui/widget/button.dart';
import 'package:jerdesh/ui/widget/labeled_text_field.dart';

class CreatePasswordPage extends StatelessWidget {
  const CreatePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
          child: Column(
            children: [
              Spacer(flex: 1),
              Text(
                'Создать пароль',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 8),
              Text(
                'Длина пароля должна составлять не менее 6 символов',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
              LabeledTextField(
                label: '',
                hint: 'Новый пароль',
                controller: TextEditingController(),
                isPassword: true,
              ),
              LabeledTextField(
                label: '',
                hint: 'Подтвердите пароль',
                controller: TextEditingController(),
                isPassword: true,
              ),
              SizedBox(height: 24),
              Button(
                text: 'Подтвердить',
                onTap: () {},
              ),
              Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
