// ignore_for_file: must_be_immutable, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:news/models/category_model.dart';

class HomePage extends StatelessWidget {
  Function setCategory;
  HomePage({super.key, required this.setCategory});

  List<CategoryModel> categories = [
    CategoryModel(image: "General", category: "general"),
    CategoryModel(image: "Business", category: "business"),
    CategoryModel(image: "Entertainment", category: "entertainment"),
    CategoryModel(image: "Health", category: "health"),
    CategoryModel(image: "Science", category: "science"),
    CategoryModel(image: "Technology", category: "technology"),
    CategoryModel(image: "Sports", category: "sports"),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          "Good Morning",
          style: TextStyle(
            color: Color(0xff171717),
            fontSize: 24,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          "Here is Some News For You",
          style: TextStyle(
            color: Color(0xff171717),
            fontSize: 24,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8),
        Expanded(
          child: ListView.builder(
            itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.asset(
                        "assets/images/${categories[index].image}.png",
                      ),
                    ),
                    Positioned(
                      right: index.isEven ? 16 : null,
                      left: index.isEven ? null : 16,
                      bottom: 16,
                      child: GestureDetector(
                        onTap: () => setCategory(categories[index]),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadiusGeometry.circular(84),
                            color: Colors.white.withOpacity(0.5),
                          ),
                          height: 54,
                          width: 170,
                          child: Row(
                            children: [
                              if (index.isOdd)
                                CircleAvatar(
                                  backgroundColor: Colors.white,
                                  radius: 26,
                                  child: Icon(
                                    Icons.arrow_back_ios_new_rounded,
                                    color: Color(0xff171717),
                                  ),
                                ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 14),
                                child: Text(
                                  "View All",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 24,
                                    color: Color(0xff171717),
                                  ),
                                ),
                              ),
                              if (index.isEven)
                                CircleAvatar(
                                  backgroundColor: Colors.white,
                                  radius: 26,
                                  child: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: Color(0xff171717),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            itemCount: 7,
          ),
        ),
      ],
    );
  }
}
