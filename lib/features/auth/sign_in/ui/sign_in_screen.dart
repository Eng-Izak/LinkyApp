import 'package:flutter/material.dart';
import 'package:linky_app/core/shared/widgets/general_custom_button_widget.dart';
import 'package:linky_app/core/theming/theming_colors.dart';
import 'package:linky_app/features/auth/sign_in/ui/widgets/custom_text_field.dart';
import 'package:linky_app/features/auth/sign_in/ui/widgets/remember_me_widget.dart';
import 'package:linky_app/features/auth/sign_in/ui/widgets/social_media_log_in_widget.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  // // الألوان المستخرجة من التصميم
  // static const Color primaryColor = Color(0xFF704214);
  // static const Color inputFillColor = Color(
  //   0xFFFFF3E0,
  // ); // درجة فاتحة من البرتقالي/البيج
  // static const Color textColor = Color(0xFF1A1A1A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // الأيقونة العلوية
              Center(
                child: const Icon(
                  Icons.mark_unread_chat_alt_rounded,
                  color: ThemingColors.secondary,
                  size: 40,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'مرحباً بك مجدداً!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: ThemingColors.onSurface,
                ),
              ),
              const Text(
                'أدخل تفاصيل حسابك للمتابعة',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 40),

              // حقل البريد الإلكتروني
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'البريد الإلكتروني',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 8),
              CustomTextField(
                hint: 'example@mail.com',
                icon: Icons.email_outlined,
              ),

              const SizedBox(height: 20),

              // حقل كلمة المرور
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'نسيت كلمة المرور؟',
                      style: TextStyle(color: ThemingColors.tertiary),
                    ),
                  ),
                  const Text(
                    'كلمة المرور',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              CustomTextField(hint: '********', icon: Icons.lock_outline),

              const SizedBox(height: 10),

              // تذكرني
              RememberMeWidget(),
              const SizedBox(height: 10),
              GeneralCustomButtonWidget(
                onTap: () {},
                width: 350,
                hight: 70,
                txt: 'تسجيل الدخول',
                buttonColor: ThemingColors.tertiary,
                icon: Icons.arrow_back,
                borderRadius: 50,
                inColor: Colors.white,
              ),

              // زر تسجيل الدخول
              const SizedBox(height: 20),

              // فاصل "أو عبر"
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

              const SizedBox(height: 30),

              SocialMediaLogInWidget(),

              const SizedBox(height: 40),

              Row(
                mainAxisAlignment: .center,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'أنشئ حساباً جديداً!',
                      style: TextStyle(
                        color: ThemingColors.tertiary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Text('ليس لديك حساب؟'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
