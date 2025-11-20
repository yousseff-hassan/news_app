// import 'package:flutter/material.dart';
import 'package:news_app/core/routes_manager/assets_manager.dart';

class CategoryModel {
  String imagePath;
  String id;
  String title;
  CategoryModel({
    required this.id,
    required this.title,

    required this.imagePath,
  });
  static List<CategoryModel> categories = [
    CategoryModel(id: 'planet', title: 'planet', imagePath: ImageAssets.planet),
    CategoryModel(id: 'Business', title: 'Business', imagePath: ImageAssets.cash),
    CategoryModel(id: 'Sports', title: 'Sports', imagePath: ImageAssets.messi),
    CategoryModel(id: 'Entertainment',title: 'Entertainment',imagePath: ImageAssets.mega),
    // CategoryModel(id: 'id', title: 'Popcorn', imagePath: ImageAssets.popcorn),
    CategoryModel(id: 'sd', title: 'sd', imagePath: ImageAssets.sd),
  ];
}
