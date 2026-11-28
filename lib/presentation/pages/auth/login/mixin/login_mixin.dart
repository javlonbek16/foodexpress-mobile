import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodexpress_mobile/application/auth/login/login_bloc.dart';
import 'package:foodexpress_mobile/application/auth/login/login_event.dart';
import 'package:foodexpress_mobile/presentation/pages/auth/login/login_page.dart';

mixin LoginMixin on State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isObscure = true;

  void togglePasswordVisibility() {
    isObscure = !isObscure;
    setState(() {});
  }

  void login() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isNotEmpty && password.isNotEmpty) {
      context.read<LoginBloc>().add(LoginButtonPressed(email: email, password: password));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Email va parolni to'ldiring!")));
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
