import 'package:fitness_app/component/button/app_button.dart';
import 'package:fitness_app/component/text/content.dart';
import 'package:fitness_app/core/resource/app_asset.dart';
import 'package:fitness_app/core/resource/app_color.dart';
import 'package:fitness_app/core/utils/app_system_ui_overlay.dart';
import 'package:fitness_app/core/utils/extension/app_edge_insets.dart';
import 'package:fitness_app/core/utils/extension/app_font_weight.dart';
import 'package:fitness_app/core/utils/extension/app_navigation.dart';
import 'package:fitness_app/core/utils/extension/app_text_style.dart';
import 'package:fitness_app/modules/auth/presentation/routes/register_view_initial_params.dart';
import 'package:fitness_app/modules/auth/widgets/gender_card.dart';
import 'package:fitness_app/routes/app_route_names.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GenderSelectionView extends StatefulWidget {
  const GenderSelectionView({super.key});

  @override
  State<GenderSelectionView> createState() => _GenderSelectionViewState();
}

class _GenderSelectionViewState extends State<GenderSelectionView> {
  static const _genders = <_GenderOption>[
    _GenderOption(value: 'male', title: 'Male', assetPath: AppAsset.male),
    _GenderOption(value: 'female', title: 'Female', assetPath: AppAsset.female),
  ];

  String? _selectedGender;

  void _continueToRegister() {
    final gender = _selectedGender;
    if (gender == null) return;

    context.pushNamed(
      AppRouteNames.register,
      extra: RegisterViewInitialParams(gender: gender),
    );
  }

  void _selectGender(String gender) {
    setState(() => _selectedGender = gender);
  }

  @override
  Widget build(BuildContext context) {
    return AppSystemUiOverlay(
      iconBrightness: Brightness.dark,
      statusBarColor: Colors.transparent,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: AppColor.base,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.pagePadding.left),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Content(
                  data: 'Welcome to Achieving Your Dream'.toUpperCase(),
                  textStyle: context.headingText.copyWith(height: 0.9),
                  size: MediaQuery.sizeOf(context).width * .2,
                  weight: AppFontWeight.extraBold,
                ),
                const SizedBox(height: 30),
                Row(
                  spacing: 10,
                  children: _genders.map((gender) {
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => _selectGender(gender.value),
                        child: GenderCard(
                          imageUrl: gender.assetPath,
                          title: gender.title,
                          isSelected: _selectedGender == gender.value,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(
            bottom: context.pagePadding.bottom + 20,
            right: context.pagePadding.right,
            left: context.pagePadding.left,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 20,
            children: [
              AppButton.iconWithText(
                onTap: _continueToRegister,
                isDisable: _selectedGender == null,
                title: 'Continue',
                iconPath: AppAsset.arrow,
                isLeft: false,
                iconSize: 12,
                fontSize: 18,
                fontWeight: AppFontWeight.semiBold,
                radius: 50,
              ),
              GestureDetector(
                onTap: () => context.popPage(),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: context.bodyText.copyWith(
                      color: AppColor.primaryText,
                      fontWeight: AppFontWeight.semiBold,
                    ),
                    children: [
                      const TextSpan(text: "Don't have an account?"),
                      const WidgetSpan(child: SizedBox(width: 7)),
                      TextSpan(
                        text: 'Signin',
                        style: context.bodyText.copyWith(
                          color: AppColor.primary,
                          fontWeight: AppFontWeight.semiBold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GenderOption {
  final String value;
  final String title;
  final String assetPath;

  const _GenderOption({
    required this.value,
    required this.title,
    required this.assetPath,
  });
}
