// L04 · widgets/info_row.dart — แถวข้อมูล ไอคอน + ชื่อ + ค่า (ข้อ 3 เขียนเอง)
import 'package:material_ui/material_ui.dart';

import '../app_style.dart';

class InfoRow extends StatelessWidget {
  // ข้อ 3 ตัวแปร 3 ตัว: icon · label · value
  final IconData icon;
  final String label;
  final String value;

  const InfoRow({super.key, required this.icon , required this.label , required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary),
        const SizedBox(width: 12),
        Text(label, style: AppText.subtitle,),
        Spacer(),
        Text(value, style: AppText.label)
      ],
    );
  }
}
