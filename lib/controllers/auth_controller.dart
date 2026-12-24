import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:ifcam/data/dummy_data.dart';
import 'package:ifcam/models/user.dart';
import 'package:ifcam/pages/main_shell.dart';

class AuthController extends GetxController {
  Rxn<User> user = Rxn<User>();

  void login(
    BuildContext context,
    GlobalKey<FormState> formKey,
    String email,
    String password,
  ) {
    if (!formKey.currentState!.validate()) return;

    user.value = findUserByEmail(email);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainShell()),
    );
  }

  void updateUser(String fullName, String nim, String email, String phoneNum) {
    final current = user.value;
    if (current == null) return;

    user.value = current.copyWith(
      fullName: fullName,
      nim: nim,
      email: email,
      phoneNum: phoneNum,
    );
  }
}
