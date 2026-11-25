import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fitness_app/core/resource/app_color.dart';
import 'package:fitness_app/component/text/content.dart';
import 'package:fitness_app/core/utils/extension/app_text_style.dart';
import 'package:fitness_app/modules/auth/presentation/blocs/register/register_bloc.dart';


class RegisterView extends StatefulWidget {
  final RegisterBloc bloc;
  const RegisterView({
    super.key,
    required this.bloc,
  });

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
    final gender = widget.bloc.initialParams.gender;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColor.base,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (gender != null)
                Content(
                  data: 'Selected gender: ${_displayGender(gender)}',
                  textStyle: context.bodyText,
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _displayGender(String gender) =>
      gender[0].toUpperCase() + gender.substring(1);
}

