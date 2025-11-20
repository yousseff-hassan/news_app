import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/config/theme/colors_manager.dart';

class CustomDropdown extends StatelessWidget {
  final String label;
  final IconData icon;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const CustomDropdown({
    super.key,
    required this.label,
    required this.icon,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ===== Label + Icon =====
        Row(
          children: [
            Icon(icon, color: ColorsManager.white),
            const SizedBox(width: 10),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: ColorsManager.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // ===== Dropdown Container =====
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: ColorsManager.black,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: ColorsManager.grey.shade700, width: 1),
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            dropdownColor: ColorsManager.black,
            underline: const SizedBox(),
            icon: const Icon(Icons.arrow_drop_down, color: ColorsManager.white),

            // 🔹 النص المعروض داخل الـ Dropdown
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: ColorsManager.white,
            ),

            // 🔹 العناصر اللي بتظهر عند الفتح
            items: items.map((item) {
              return DropdownMenuItem(
                value: item,
                child: Text(
                  item,
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: ColorsManager.white,
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
