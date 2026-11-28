import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodexpress_mobile/application/auth/otp/otp_bloc.dart';
import 'package:foodexpress_mobile/application/auth/otp/otp_event.dart';
import 'package:foodexpress_mobile/presentation/pages/auth/register/register_page.dart';

mixin RegisterMixin on State<RegisterPage> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmPassCtrl = TextEditingController();
  final otpCtrl = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool isObscure = true;
  bool isObscureConfirm = true;

  void togglePasswordVisibility() {
    isObscure = !isObscure;
    setState(() {});
  }

  void toggleConfirmPasswordVisibility() {
    isObscureConfirm = !isObscureConfirm;
    setState(() {});
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Parolni kiriting";
    }

    if (value.length < 8) {
      return "Parol kamida 8 ta belgidan iborat bo'lishi kerak";
    }

    return null;
  }

  String? confirmPasswordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Parolni kiriting";
    }

    if (value != passCtrl.text) {
      return "Parollar mos kelmadi";
    }

    return null;
  }

  void sendOtp() {
    if (formKey.currentState!.validate()) {
      context.read<OtpBloc>().add(SendOtpEvent(emailCtrl.text));
    }
  }

  void showOtpDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("Kodni tasdiqlang"),
        content: TextFormField(
          controller: otpCtrl,
          decoration: const InputDecoration(hintText: "Emailga kelgan kod"),
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.read<OtpBloc>().add(VerifyOtpEvent(email: emailCtrl.text, code: otpCtrl.text));
            },
            child: const Text("Tasdiqlash"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    passCtrl.dispose();
    confirmPassCtrl.dispose();
    otpCtrl.dispose();
    super.dispose();
  }
}
