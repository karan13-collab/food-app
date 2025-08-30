import 'package:flutter/material.dart';

class CategoryModel{
  String name;
  String iconPath;
  Color boxColor;

  CategoryModel({
    required this.name,
    required this.iconPath,
    required this.boxColor,
});
  static List<CategoryModel> getCategories(){
    List<CategoryModel> categories = [];
    
    categories.add(
      CategoryModel(name: 'Salad', iconPath: 'assets/icons/salad.svg', boxColor: Color(0xff92A3FD))
    );

    categories.add(
        CategoryModel(name: 'Cake', iconPath: 'assets/icons/cake.svg', boxColor: Color(0xffC588F2))
    );

    categories.add(
        CategoryModel(name: 'Pancake', iconPath: 'assets/icons/pancakes.svg', boxColor: Color(0xff92A3FD))
    );
    categories.add(
        CategoryModel(name: 'Smoothie', iconPath: 'assets/icons/smoothie.svg', boxColor: Color(0xffC588F2))
    );
    return categories;
  }
}