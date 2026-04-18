import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:linky_app/core/shared/widgets/general_custom_button_widget.dart';
import 'package:linky_app/core/theming/theming_colors.dart';
import 'package:linky_app/features/auth/sign_in/ui/widgets/custom_text_field.dart';
import 'package:linky_app/features/auth/sign_in/ui/widgets/remember_me_widget.dart';
import 'package:linky_app/features/auth/sign_in/ui/widgets/social_media_log_in_widget.dart';

// ignore: must_be_immutable
class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  static String id = "/signUp";
  String? email, password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Center(
                child: const Icon(
                  Icons.mark_unread_chat_alt_rounded,
                  color: kSecondary,
                  size: 40,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'مرحباً بك!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: kOnSurface,
                ),
              ),
              const Text(
                'أدخل تفاصيلك لتسجيلك كمستخدم',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 20),
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "الاسم",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 5),
              CustomTextField(hint: 'ادخل الاسم كاملا', icon: Icons.person_add),

              const SizedBox(height: 10),

              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'البريد الإلكتروني',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 5),
              CustomTextField(
                onChange: (data) {
                  email = data;
                },
                hint: 'example@mail.com',
                icon: Icons.email_outlined,
              ),

              const SizedBox(height: 10),

              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'انشأ كلمة المرور',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              CustomTextField(
                onChange: (data) {
                  password = data;
                },
                hint: '********',
                icon: Icons.lock_outline,
              ),

              const SizedBox(height: 5),

              RememberMeWidget(),
              const SizedBox(height: 5),
              GeneralCustomButtonWidget(
                onTap: () async {
                  try {
                    await authUser();
                  } on FirebaseAuthException catch (e) {
                    if (e.code == "weak-password") {
                      // ignore: use_build_context_synchronously
                      authSnackBarMessage(context, "Your Password Is Weak");
                    } else if (e.code == "email-already-in-use") {
                      // ignore: use_build_context_synchronously
                      authSnackBarMessage(context, "your email already exist");
                    } else {
                      // ignore: use_build_context_synchronously
                      authSnackBarMessage(context, e.toString());
                    }
                  }
                  ScaffoldMessenger.of(
                    // ignore: use_build_context_synchronously
                    context,
                  ).showSnackBar(SnackBar(content: Text("success")));
                },
                width: 350,
                hight: 70,
                txt: 'تسجيل مستخدم جديد',
                buttonColor: kTertiary,
                icon: Icons.arrow_back,
                borderRadius: 50,
                inColor: Colors.white,
              ),

              const SizedBox(height: 10),

              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('أو عبر', style: TextStyle(color: Colors.grey)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 15),

              SocialMediaLogInWidget(),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: .center,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "قم بتسجيل الدخول ",
                      style: TextStyle(
                        color: kTertiary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Text(' !لديك حساب بالفعل؟ '),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void authSnackBarMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<UserCredential> authUser() {
    return FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email!,
      password: password!,
    );
  }
}
