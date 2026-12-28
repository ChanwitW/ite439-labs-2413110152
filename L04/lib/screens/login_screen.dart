// L04 · screens/login_screen.dart — หน้า Login (ข้อ 1 · 2 · 4)
// ชื่อ-สกุล: ______________________  รหัสนักศึกษา: ____________
import 'package:material_ui/material_ui.dart';

import '../app_style.dart';

// TODO 1.6 พิมพ์ import labeled_field และ or_divider ใต้บรรทัดนี้

// TODO 2.1 คลิก StatelessWidget → Ctrl + . → Convert to StatefulWidget
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 72),
              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('MR', style: AppText.logo),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'MeetRoom',
                style: AppText.title,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'จองห้องประชุมของคณะ',
                style: AppText.subtitle,
                textAlign: TextAlign.center,
              ),

              // ช่องอีเมล: 1.6 ครอบ LabeledField · 2.3 TextFormField · 4.5 validator
              const SizedBox(height: 40),
              const Text('อีเมล', style: AppText.label),
              const SizedBox(height: 8),
              Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border, width: 1.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.mail_outline, size: 18, color: AppColors.muted),
                    SizedBox(width: 10),
                    Text('you@tni.ac.th', style: AppText.hint),
                  ],
                ),
              ),

              // ช่องรหัสผ่าน: 1.6 ครอบ LabeledField · 2.4 TextFormField + ปุ่มตา · 4.5 validator
              const SizedBox(height: 16),
              const Text('รหัสผ่าน', style: AppText.label),
              const SizedBox(height: 8),
              Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border, width: 1.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.lock_outline, size: 18, color: AppColors.muted),
                    SizedBox(width: 10),
                    Text('••••••••', style: AppText.hint),
                  ],
                ),
              ),

              const SizedBox(height: 12),
              const Align(
                alignment: Alignment.centerRight,
                child: Text('ลืมรหัสผ่าน?', style: AppText.link),
              ),

              const SizedBox(height: 24),
              // TODO 1.6 ลบ style: ของปุ่ม (ใช้ Theme) · 4.6 onPressed: _login
              ElevatedButton(
                style: AppButtons.primary,
                onPressed: () {},
                child: const Text('เข้าสู่ระบบ'),
              ),

              const SizedBox(height: 16),
              // TODO 1.6 แทน Row แถบ หรือ ด้วย const OrDivider()
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text('หรือ', style: AppText.small),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 16),
              OutlinedButton(
                style: AppButtons.outline,
                onPressed: () {},
                child: const Text('เข้าสู่ระบบด้วยบัญชีคณะ'),
              ),

              const Spacer(),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('ยังไม่มีบัญชี? ', style: AppText.subtitle),
                  Text('สมัครสมาชิก', style: AppText.link),
                ],
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}
