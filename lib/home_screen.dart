import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/articles_search.dart';
import 'package:news/core/theme_provider.dart';
import 'package:news/models/category_model.dart';
import 'package:news/pages/home_page.dart';
import 'package:news/pages/news_page.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "home_screen";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedLanguage = "English";
  String selectedTheme = "Light";
  CategoryModel? categoryModel;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: SafeArea(
          child: Column(
            children: [
              Container(
                color: Colors.white,
                width: 269.w,
                height: 166.h,
                child: Center(
                  child: Text(
                    "News App",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      height: 1.5,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(16),
                  color: Colors.black,
                  child: Column(
                    spacing: 24,
                    children: [
                      GestureDetector(
                        onTap: () {
                          categoryModel = null;
                          setState(() {});
                          Navigator.of(context).pop();
                        },
                        child: Row(
                          children: [
                            Icon(Icons.home_outlined, color: Colors.white),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8.w),
                              child: Text(
                                "Go To Home",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 8,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.imagesearch_roller_outlined,
                                color: Colors.white,
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                  "Theme",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(color: Colors.white),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                dropdownColor: Colors.black,
                                icon: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                  ),
                                  child: Icon(
                                    Icons.arrow_drop_down,
                                    color: Colors.white,
                                  ),
                                ),
                                value: selectedTheme,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                                items: ["Light", "Dark"].map((String theme) {
                                  return DropdownMenuItem<String>(
                                    value: theme,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 16.w,
                                      ),
                                      child: Text(theme),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  selectedTheme = value!;
                                  setState(() {});
                                  provider.toggleTheme();
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 8,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.language, color: Colors.white),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.w),
                                child: Text(
                                  "Language",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.white),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                dropdownColor: Colors.black,
                                value: selectedLanguage,
                                icon: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                  ),
                                  child: Icon(
                                    Icons.arrow_drop_down,
                                    color: Colors.white,
                                  ),
                                ),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                                items: ["English", "Arabic"].map((
                                  String language,
                                ) {
                                  return DropdownMenuItem<String>(
                                    value: language,
                                    child: Padding(
                                      padding: EdgeInsetsGeometry.symmetric(
                                        horizontal: 16.w,
                                      ),
                                      child: Text(language),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  selectedLanguage = value!;
                                  setState(() {});
                                  if (selectedLanguage == "English") {
                                    context.setLocale(Locale('en'));
                                  } else {
                                    context.setLocale(Locale('ar'));
                                  }
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          categoryModel == null ? "Home" : categoryModel!.image,
          style: TextStyle(
            color: Color(0xff171717),
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Color(0xff171717)),
            onPressed: () {
              Navigator.pushNamed(context, ArticlesSearch.routeName);
            },
          )
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 24),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: categoryModel == null
            ? HomePage(setCategory: setCategory)
            : NewsPage(category: categoryModel!),
      ),
    );
  }

  setCategory(CategoryModel category) {
    categoryModel = category;
    setState(() {});
  }
}
