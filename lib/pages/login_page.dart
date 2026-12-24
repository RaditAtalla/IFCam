import 'package:flutter/material.dart';
import 'package:ifcam/controllers/auth_controller.dart';
import 'package:ifcam/data/dummy_data.dart';
import 'package:get/get.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final controller = Get.find<AuthController>();

  final formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  bool passwordHidden = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFEFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
          child: Column(
            children: [
              Image.asset('assets/img/logo_iflab.png', width: 150),
              const SizedBox(height: 10),
              const Text(
                'Attendance System',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const Text(
                'Sistem Presensi Asisten Laboratorium Informatika',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Akun email',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: emailCtrl,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Harap masukkan email";
                          }

                          var account = findUserByEmail(value);
                          if (account == null) {
                            return "Email tidak ditemukan";
                          }

                          return null;
                        },

                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            Icons.alternate_email_outlined,
                            color: Colors.blueGrey,
                          ),
                          hintText: 'asprak@iflab.ac.id',
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFEFEFFF),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Password',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: passwordCtrl,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Harap masukkan password";
                          }

                          var account = findUserByEmail(emailCtrl.text);
                          if (account == null) {
                            return null;
                          }

                          if (account.password != value) {
                            return "Password salah";
                          }

                          return null;
                        },
                        obscureText: passwordHidden,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            Icons.lock_outline,
                            color: Colors.blueGrey,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                passwordHidden = !passwordHidden;
                              });
                            },
                            icon: Icon(
                              passwordHidden
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.blueGrey,
                            ),
                          ),
                          hintText: '********',
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFEFEFFF),
                        ),
                      ),
                      const SizedBox(height: 40),
                      FilledButton(
                        onPressed: () => controller.login(
                          context,
                          formKey,
                          emailCtrl.text.trim(),
                          passwordCtrl.text.trim(),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF1E40AF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          minimumSize: const Size.fromHeight(60),
                        ),
                        child: const Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'Developed by Izin Kompe',
                style: TextStyle(color: Colors.blueGrey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
