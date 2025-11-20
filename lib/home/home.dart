import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/config/theme/colors_manager.dart';
import 'package:news_app/models/category_items.dart';
import 'package:news_app/home/drawer.dart';
import 'package:news_app/models/category_model.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,

      // 🧱 هنا بنربط الـ Drawer
      drawer: const AppDrawer(),

      appBar: AppBar(
        backgroundColor: ColorsManager.black,
        centerTitle: true,
        title: Text(
          'Home',
          style: GoogleFonts.inter(
            fontSize: 24.sp,
            fontWeight: FontWeight.w500,
            color: ColorsManager.white,
          ),
        ),

        // 👇 ده اللي بيخلي الثلاث شرط يظهروا
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            child: Text(
              'Good Morning \nHere is Some News For You',
              style: GoogleFonts.inter(
                fontSize: 24.sp,
                fontWeight: FontWeight.w500,
                color: ColorsManager.white,
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) =>
                  CategoryItems(category: CategoryModel.categories[index]),
              separatorBuilder: (context, index) => SizedBox(height: 12.h),
              itemCount: CategoryModel.categories.length,
            ),
          ),
        ],
      ),
    );
  }
}
