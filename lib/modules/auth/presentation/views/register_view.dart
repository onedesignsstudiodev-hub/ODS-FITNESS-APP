import 'dart:async';

import 'package:fitness_app/component/button/app_button.dart';
import 'package:fitness_app/component/text_field/label_text_field.dart';
import 'package:fitness_app/core/utils/extension/app_edge_insets.dart';
import 'package:fitness_app/core/utils/extension/app_font_weight.dart';
import 'package:fitness_app/core/utils/extension/app_sized_box.dart';
import 'package:fitness_app/routes/app_route_names.dart';
import 'package:flutter/material.dart';
import 'package:fitness_app/core/resource/app_color.dart';
import 'package:fitness_app/component/text/content.dart';
import 'package:fitness_app/core/utils/extension/app_text_style.dart';
import 'package:fitness_app/modules/auth/presentation/blocs/register/register_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../component/image/app_network_image.dart';
import '../../../../core/resource/app_asset.dart';

class RegisterView extends StatefulWidget {
  final RegisterBloc bloc;
  const RegisterView({super.key, required this.bloc});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  @override
  void dispose() {
    unawaited(widget.bloc.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final gender = widget.bloc.initialParams.gender; gender value comment

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColor.base,
      appBar: AppBar(backgroundColor: AppColor.base),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Content(
                data: 'Registration'.toUpperCase(),
                textStyle: context.headingText.copyWith(height: 0.9),
                size: MediaQuery.sizeOf(context).width * .2,
                weight: AppFontWeight.extraBold,
              ),
              20.heightBox,
              Content(
                data: 'Fill in the fields with information about yourself',
                textStyle: context.bodyText.copyWith(height: 0.9),
                // weight: AppFontWeight.extraBold,
              ),
              20.heightBox,
              ContentFields(),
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
              // onTap: ()=>context.goNamed(AppRouteNames.login),
              title: 'Finish',
              iconPath: AppAsset.arrow,
              isLeft: false,
              iconSize: 12,
              fontSize: 18,
              fontWeight: AppFontWeight.semiBold,
              radius: 50,
            ),
            GestureDetector(
              onTap: () => context.goNamed(AppRouteNames.login),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: context.bodyText.copyWith(
                    color: AppColor.primaryText,
                    fontWeight: AppFontWeight.semiBold,
                  ),
                  children: [
                    const TextSpan(text: "Do you have an account?"),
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
    );
  }
}

class ContentFields extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LabelTextField(
          // suffixIcon: Padding(
          //   padding: const EdgeInsets.only(right: 15),
          //   child: AppImage.svg(svgPath: AppAsset.email, size: 24),
          // ),
          hintStyle: context.bodyText.copyWith(
            color: AppColor.primaryText.withValues(alpha: 0.7),
            fontSize: 16,
            fontWeight: AppFontWeight.regular,
          ),
          hintText: 'John Deo',
          fillColor: AppColor.transparent,
          labelText: 'Full Name',
          labelStyle: context.bodyText.copyWith(
            color: AppColor.primaryText,
            fontSize: 16,
            fontWeight: AppFontWeight.semiBold,
          ),
          radius: 50,
          contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
          textStyle: context.bodyText.copyWith(
            color: AppColor.primaryText,
            fontSize: 16,
            fontWeight: AppFontWeight.semiBold,
          ),
        ),
        20.heightBox,
        LabelTextField(
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 15),
            child: AppImage.asset(assetPath: AppAsset.flag, size: 24),
          ),
          hintStyle: context.bodyText.copyWith(
            color: AppColor.primaryText.withValues(alpha: 0.7),
            fontSize: 16,
            fontWeight: AppFontWeight.regular,
          ),
          hintText: '+92 03xx-xxxxxxx',
          fillColor: AppColor.transparent,
          labelText: 'Phone Number',
          labelStyle: context.bodyText.copyWith(
            color: AppColor.primaryText,
            fontSize: 16,
            fontWeight: AppFontWeight.semiBold,
          ),
          radius: 50,
          contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
          textStyle: context.bodyText.copyWith(
            color: AppColor.primaryText,
            fontSize: 16,
            fontWeight: AppFontWeight.semiBold,
          ),
        ),
        20.heightBox,
        LabelTextField(
          suffixIcon: Padding(
            padding: const EdgeInsets.only(right: 15),
            child: AppImage.svg(svgPath: AppAsset.email, size: 24),
          ),
          hintStyle: context.bodyText.copyWith(
            color: AppColor.primaryText.withValues(alpha: 0.7),
            fontSize: 16,
            fontWeight: AppFontWeight.regular,
          ),
          hintText: 'Hristo@gmail.com',
          fillColor: AppColor.transparent,
          labelText: 'Your Email',
          labelStyle: context.bodyText.copyWith(
            color: AppColor.primaryText,
            fontSize: 16,
            fontWeight: AppFontWeight.semiBold,
          ),
          radius: 50,
          contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
          textStyle: context.bodyText.copyWith(
            color: AppColor.primaryText,
            fontSize: 16,
            fontWeight: AppFontWeight.semiBold,
          ),
        ),
        20.heightBox,
        LabelTextField(
          suffixIcon: Padding(
            padding: const EdgeInsets.only(right: 15),
            child: AppImage.svg(svgPath: AppAsset.email, size: 24),
          ),
          hintStyle: context.bodyText.copyWith(
            color: AppColor.primaryText.withValues(alpha: 0.7),
            fontSize: 16,
            fontWeight: AppFontWeight.regular,
          ),
          iconColor: AppColor.primaryText,
          hintText: '**********',
          fillColor: AppColor.transparent,
          labelText: 'Password',
          labelStyle: context.bodyText.copyWith(
            color: AppColor.primaryText,
            fontSize: 16,
            fontWeight: AppFontWeight.semiBold,
          ),
          radius: 50,
          obscureText: true,
          contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
          textStyle: context.bodyText.copyWith(
            color: AppColor.primaryText,
            fontSize: 16,
            fontWeight: AppFontWeight.semiBold,
            letterSpacing: 0.1,
          ),
        ),
      ],
    );
  }
}
