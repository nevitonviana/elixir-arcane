import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/ui/themes/colors.dart';
import '../../../core/ui/themes/images.dart';
import '../../../core/ui/themes/text_styles.dart';
import '../../../core/ui/widgets/image_cache.dart';

class CardCustom extends StatelessWidget {
  final String imageUrl;
  final String title;

  const CardCustom({super.key, required this.imageUrl, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 175,
      decoration: BoxDecoration(
        color: AppColors.lightBeige,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(child: ImageCaches(imageUrl: imageUrl)),
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Text(
              "Card Customizado",
              style: AppTextStyles.titleH3.copyWith(
                color: Colors.black,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
