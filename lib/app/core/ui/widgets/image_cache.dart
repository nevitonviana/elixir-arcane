import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../themes/colors.dart';
import '../themes/images.dart';
import '../themes/text_styles.dart';

class ImageCaches extends StatelessWidget {
  const ImageCaches({super.key, required this.imageUrl});

  final String? imageUrl;

  bool get _hasValidUrl =>
      imageUrl != null && imageUrl!.isNotEmpty && imageUrl!.startsWith('http');

  @override
  Widget build(BuildContext context) {
    if (!_hasValidUrl) {
      return _fallbackImage();
    }

    return CachedNetworkImage(
      imageUrl: imageUrl!,
      placeholder: (context, _) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(30),
        color: Colors.transparent,
        child: const Center(child: CircularProgressIndicator()),
      ),
      errorWidget: (_, __, ___) => _fallbackImage(),
      imageBuilder: (context, imageProvider) => Container(
        height: 190,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
        ),
      ),
    );
  }

  Widget _fallbackImage() {
    return Container(
      height: 190,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.lightBeige,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 125,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Images.DRINK),
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Sem imagem",
            style: AppTextStyles.titleH2.copyWith(
              color: AppColors.mutedBrownColor,
            ),
          ),
        ],
      ),
    );
  }
}
