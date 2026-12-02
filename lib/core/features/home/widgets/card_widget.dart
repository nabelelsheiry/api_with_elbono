import 'package:api_with_elbono/core/constants/app_colors.dart';
import 'package:api_with_elbono/core/constants/app_text_styles.dart';
import 'package:api_with_elbono/core/features/product/views/product_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CardWidget extends StatelessWidget {
  final double rate;
  final String name;
  final String description;
  final String image;

  const CardWidget({
    super.key,
    required this.rate,
    required this.name,
    required this.description,
    required this.image,
  });

  Widget _buildImage() {
    final trimmed = image.trim();
    final isNetwork =
        trimmed.startsWith('http://') || trimmed.startsWith('https://');

    if (trimmed.isEmpty) {
      return const SizedBox(
        height: 160,
        width: double.infinity,
        child: Center(child: Icon(Icons.fastfood, size: 40)),
      );
    }

    if (isNetwork) {
      return Image.network(
        trimmed,
        width: double.infinity,
        height: 160,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const SizedBox(
            height: 160,
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return const SizedBox(
            height: 160,
            child: Center(child: Icon(Icons.broken_image, size: 40)),
          );
        },
      );
    }

    return Image.asset(
      trimmed,
      width: double.infinity,
      height: 160,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return const SizedBox(
          height: 160,
          child: Center(child: Icon(Icons.broken_image, size: 40)),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProductView()),
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.only(top: 8, right: 8, left: 8, bottom: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: _buildImage(),
              ),
              const Gap(6),
              Text(
                name,
                style: AppTextStyles.black14w500,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                description,
                style: AppTextStyles.black14w500,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.yellow, size: 18),
                  const Gap(5),
                  Text("$rate"),
                  const Spacer(),
                  Icon(
                    CupertinoIcons.heart_fill,
                    color: AppColors.primary,
                    size: 18,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}