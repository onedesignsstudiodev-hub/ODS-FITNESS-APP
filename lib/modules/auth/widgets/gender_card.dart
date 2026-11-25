import 'package:fitness_app/component/image/app_network_image.dart';
import 'package:fitness_app/component/text/content.dart';
import 'package:fitness_app/core/resource/app_color.dart';
import 'package:fitness_app/core/utils/extension/app_font_weight.dart';
import 'package:fitness_app/core/utils/extension/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

class GenderCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final bool isSelected;

  const new({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      height: MediaQuery.of(context).size.width * 0.55,
      width: MediaQuery.of(context).size.width * 0.425,
      decoration: BoxDecoration(
        color: isSelected ? AppColor.primary : AppColor.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withValues(alpha: 0.15),
            offset: Offset(0, 0),
            blurRadius: 15,
            // spreadRadius: ,
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned.fill(top: 10, child: AppImage.asset(assetPath: imageUrl)),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.425,
              height: 100,
              decoration: BoxDecoration(gradient: AppColor.iconBgGradient),
            ),
          ),
          Positioned(
            bottom: 25,
            left: 0,
            right: 0,
            child: Content(
              data: title,
              textStyle: context.bodyText.copyWith(
                color: AppColor.primary,
                fontWeight: AppFontWeight.semiBold,
              ),
              size: 20,
              alignment: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
