// news_list_widget.dart - الكود النهائي والمُحسن

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/services/article_response.dart';
import 'package:news_app/services/api_manger.dart';
// 💡 تأكد إنك عملت flutter pub get عشان السطر ده مايديش خطأ
import 'package:cached_network_image/cached_network_image.dart'; 


class NewsListWidget extends StatelessWidget {
  final String sourceId;
  const NewsListWidget({super.key, required this.sourceId});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ArticleResponse>(
      future: ApiManager.getArticles(sourceId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: Colors.white));
        }

        if (snapshot.hasError || snapshot.data?.status != 'ok') {
          String errorMessage = snapshot.data?.message ?? snapshot.error.toString();
          return Center(
            child: Text('Error: $errorMessage',
                style: GoogleFonts.inter(color: Colors.red)),
          );
        }

        final articles = snapshot.data!.articles ?? [];

        if (articles.isEmpty) {
          return Center(
              child: Text('No articles found.',
                  style: GoogleFonts.inter(color: Colors.grey)));
        }
        
        // 🧱 عرض الأخبار بشكل منظم
        return ListView.builder(
          itemCount: articles.length,
          itemBuilder: (context, index) {
            final article = articles[index];
            
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. صورة الخبر (باستخدام CachedNetworkImage)
                  if (article.urlToImage != null) 
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: CachedNetworkImage( 
                        imageUrl: article.urlToImage!,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        // ويدجت تُعرض أثناء تحميل الصورة
                        placeholder: (context, url) => Container( 
                          height: 200,
                          color: Colors.grey[800],
                          child: const Center(child: CircularProgressIndicator(color: Colors.grey)),
                        ),
                        // ويدجت تُعرض لو فشل تحميل الصورة
                        errorWidget: (context, url, error) => Container(
                          height: 200,
                          color: Colors.grey[800],
                          child: Center(
                            child: Text(
                              'Image not available', 
                              style: GoogleFonts.inter(color: Colors.grey)
                            )
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 8),

                  // 2. عنوان المصدر والتاريخ
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // اسم المصدر
                      Text(
                        article.source?.name ?? 'Unknown Source',
                        style: GoogleFonts.inter(color: Colors.grey, fontSize: 12),
                      ),
                      // التاريخ
                      Text(
                        // هنا بنقص التاريخ لـ YYYY-MM-DD
                        article.publishedAt?.substring(0, 10) ?? '', 
                        style: GoogleFonts.inter(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // 3. عنوان الخبر
                  Text(
                    article.title ?? 'No Title Available',
                    style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  // خط فاصل بين الأخبار
                  const Divider(color: Colors.grey, height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }
}