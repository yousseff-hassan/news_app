import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/config/theme/colors_manager.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/home/news_screen.dart';

class CategoryItems extends StatelessWidget {
  const CategoryItems({super.key, required this.category});
  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160.h,
      decoration: BoxDecoration(
        color: ColorsManager.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          // الصورة
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              bottomLeft: Radius.circular(16.r),
            ),
            child: Image.asset(
              category.imagePath,
              height: 160.h,
              width: 120.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12.w),

          // النص وزر View All
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.title,
                    style: GoogleFonts.inter(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: ColorsManager.black,
                    ),
                  ),
                  const Spacer(),

                  // 🔹 زر View All القابل للضغط
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              NewsScreen(categoryName: category.title),
                        ),
                      );
                    },
                    child: Container(
                      height: 36.h,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 4.h,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'View All',
                            style: GoogleFonts.inter(
                              fontSize: 16.sp,
                              color: ColorsManager.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          CircleAvatar(
                            radius: 14.r,
                            backgroundColor: ColorsManager.black,
                            child: Icon(
                              Icons.arrow_forward_ios,
                              size: 12.sp,
                              color: ColorsManager.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
