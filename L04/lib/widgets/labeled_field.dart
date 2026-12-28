// L04 · widgets/labeled_field.dart — ป้าย + ช่องกรอก (ข้อ 1)
import 'package:material_ui/material_ui.dart';

import '../app_style.dart';

class LabeledField extends StatelessWidget {
  // TODO 1.4 พิมพ์ field label และ child ใต้บรรทัดนี้

  const LabeledField({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder(fallbackHeight: 80); // TODO 1.4 แทนด้วย Column
  }
}
