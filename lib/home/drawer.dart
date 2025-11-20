import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/config/theme/colors_manager.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  bool isDarkTheme = true;
  bool isArabic = false;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: ColorsManager.black,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Text(
              'News App',
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w700,
                fontSize: 24,
                color: ColorsManager.white,
              ),
            ),
            const SizedBox(height: 40),

            // ===== Go To Home =====
            ListTile(
              leading: const Icon(Icons.home, color: ColorsManager.white),
              title: Text(
                'Go To Home',
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: ColorsManager.white,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            const Divider(color: ColorsManager.grey),
            const SizedBox(height: 8),

            // ===== Theme Switch =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.dark_mode, color: ColorsManager.white),
                    const SizedBox(width: 10),
                    Text(
                      'Theme: ${isDarkTheme ? 'Dark' : 'Light'}',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: ColorsManager.white,
                      ),
                    ),
                  ],
                ),
                Switch(
                  activeColor: ColorsManager.white,
                  inactiveThumbColor: Colors.grey,
                  value: isDarkTheme,
                  onChanged: (value) {
                    setState(() {
                      isDarkTheme = value;
                    });
                    //  هنا تضيف كود تغيير الثيم فعليًا
                  },
                ),
              ],
            ),

            const Divider(color: ColorsManager.grey),
            const SizedBox(height: 8),

            // ===== Language Switch =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.public, color: ColorsManager.white),
                    const SizedBox(width: 10),
                    Text(
                      'Language: ${isArabic ? 'Arabic' : 'English'}',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: ColorsManager.white,
                      ),
                    ),
                  ],
                ),
                Switch(
                  activeColor: ColorsManager.white,
                  inactiveThumbColor: Colors.grey,
                  value: isArabic,
                  onChanged: (value) {
                    setState(() {
                      isArabic = value;
                    });
                    //  هنا تضيف كود تغيير اللغة فعليًا
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
