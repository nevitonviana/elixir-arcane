import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/ui/themes/colors.dart';
import '../../../core/ui/themes/images.dart';
import '../../../core/ui/themes/text_styles.dart';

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
          Expanded(
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              placeholder: (context, url) => Container(
                width: 190,
                padding: EdgeInsets.all(30),
                color: Colors.transparent,
                child: Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (context, url, error) => Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 12),
                    alignment: Alignment.center,
                    height: 125,
                    width: 150,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(8),
                      image: const DecorationImage(
                        image: AssetImage(Images.DRINK),
                      ),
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
              imageBuilder: (context, imageProvider) => Container(
                height: 190,
                width: 180,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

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
