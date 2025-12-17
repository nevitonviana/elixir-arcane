import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../themes/colors.dart';
import '../themes/images.dart';
import '../themes/text_styles.dart';

class ImageCaches extends StatelessWidget {
  const ImageCaches({super.key, required this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: imageUrl ?? UniqueKey(),
      child: CachedNetworkImage(
        imageUrl: imageUrl!,
        placeholder: (context, url) => Container(
          width: double.infinity,
          padding: const EdgeInsets.all(30),
          color: Colors.transparent,
          child: const Center(child: CircularProgressIndicator()),
        ),
        errorWidget: (context, url, error) => Container(
          decoration: BoxDecoration(
            color: AppColors.lightBeige,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(

                margin: const EdgeInsets.only(top: 12),
                alignment: Alignment.center,
                height: 125,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(8),
                  image: const DecorationImage(image: AssetImage(Images.DRINK)),
                ),
              ),

              Center(
                child: Text(
                  "Sem imagem",
                  style: AppTextStyles.titleH2.copyWith(
                    color: AppColors.mutedBrownColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        imageBuilder: (context, imageProvider) => Container(
          height: 190,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.transparent,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}
