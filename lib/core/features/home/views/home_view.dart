
import 'package:api_with_elbono/core/constants/app_assets.dart';
import 'package:api_with_elbono/core/constants/app_colors.dart';
import 'package:api_with_elbono/core/constants/app_text_styles.dart';
import 'package:api_with_elbono/core/features/auth/widgets/text_form_field_widget.dart';
import 'package:api_with_elbono/core/features/home/views/root_view.dart';
import 'package:api_with_elbono/core/features/home/widgets/category_widget.dart';
import 'package:api_with_elbono/core/network/api_services.dart';
import 'package:api_with_elbono/core/network/category_dm.dart';
import 'package:api_with_elbono/core/network/dio_client.dart';
import 'package:api_with_elbono/core/network/meal_dm.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../widgets/card_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late TextEditingController _searchController;

  Future<List<Meals>>? _futureMeal;

  late Future<List<Categories>> _futureCategory;

  List<Categories> categories = [];

  Future<void> _loadCategories() async {
    try {
      final api = ApiServices(DioClient.createDio());

      _futureCategory = api.getCategories();

      final result = await _futureCategory;

      if (!mounted) return;

      final firstCategory =
      result.isNotEmpty ? result.first.strCategory : null;
      final firstMealsFuture = firstCategory == null
          ? null
          : api.getMeals(firstCategory);
      setState(() {
        categories = result;
        _futureMeal = firstMealsFuture;
      });
    } catch (e) {
      debugPrint('Error Loading Categories: $e');
    }
  }

  void _onCategorySelected(Categories category) {
    final categoryName = category.strCategory;

    if (categoryName == null) return;

    final future = ApiServices(
      DioClient.createDio(),
    ).getMeals(categoryName);

    setState(() {
      _futureMeal = future;
    });
  }

  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    _searchController = TextEditingController();

    _loadCategories();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              top: 50,
              left: 16,
              right: 10,
            ),
            child: Row(
              children: [
                Hero(
                  tag: "logo",
                  child: Image.asset(
                    AppAssets.branding,
                    color: AppColors.primary,
                    width: 190,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    RootView.changeTab(context, 3);
                  },
                  child: CircleAvatar(
                    backgroundColor: AppColors.primary,
                    radius: 32,
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.surface,
                      child: Icon(
                        CupertinoIcons.person_alt,
                        size: 30,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Row(
            children: [
              const Gap(20),
              Text(
                "Hello, Elbono",
                style: AppTextStyles.grey14w400,
              ),
            ],
          ),

          const Gap(17),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextFormFieldWidget(
              hintText: "Search",
              controller: _searchController,
              prefixIcon: const Icon(Icons.search),
            ),
          ),

          const Gap(25),

          CategoryWidget(
            categories: categories,
            onCategorySelected: _onCategorySelected,
          ),

          Expanded(
            child: _futureMeal == null
                ? const Center(
              child: CircularProgressIndicator(),
            )
                : FutureBuilder<List<Meals>>(
              future: _futureMeal,
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text(snapshot.error.toString()),
                  );
                }

                final items = snapshot.data ?? [];

                if (items.isEmpty) {
                  return const Center(
                    child: Text("No meals found"),
                  );
                }

                return GridView.builder(
                  itemCount: items.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  padding: const EdgeInsets.only(
                    top: 10,
                    left: 10,
                    right: 10,
                  ),
                  itemBuilder: (context, index) {
                    return CardWidget(
                      rate: 7.9,
                      name: items[index].strMeal ?? "none",
                      description: items[index].strCountry ?? "none",
                      image: items[index].strMealThumb ??
                          AppAssets.burger1,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
