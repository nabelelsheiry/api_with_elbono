
import 'package:api_with_elbono/core/constants/app_colors.dart';
import 'package:api_with_elbono/core/constants/app_text_styles.dart';
import 'package:api_with_elbono/core/network/category_dm.dart';
import 'package:flutter/material.dart';

class CategoryWidget extends StatefulWidget {
  final List<Categories> categories;
  final ValueChanged<Categories> onCategorySelected;
  const CategoryWidget({super.key, required this.categories, required this.onCategorySelected});
  @override
  State<CategoryWidget> createState() => _CategoryWidgetState();
}

class _CategoryWidgetState extends State<CategoryWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        padding: const EdgeInsets.only(left: 10),
        shrinkWrap: true,
        itemCount: widget.categories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
                widget.onCategorySelected(widget.categories[index]);
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 8),

              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 10,
              ),

              decoration: BoxDecoration(
                color: selectedIndex == index
                    ? AppColors.primary
                    : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(
                child: Text(
                  widget.categories[index].strCategory ?? "none",
                  style: selectedIndex == index
                      ? AppTextStyles.white14w500
                      : AppTextStyles.green14w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
