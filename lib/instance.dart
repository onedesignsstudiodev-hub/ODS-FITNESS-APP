import 'package:get_it/get_it.dart';
import 'package:fitness_app/main.dart';
import 'package:fitness_app/core/constant/app_url.dart';
import 'package:fitness_app/core/network/network_service.dart';

import 'package:fitness_app/modules/onboarding/data/datasource/onboarding_remote_data_source.dart';
import 'package:fitness_app/modules/onboarding/data/datasource/onboarding_remote_data_source_impl.dart';
import 'package:fitness_app/modules/onboarding/data/rest_api/onboarding_rest_api_repo.dart';
import 'package:fitness_app/modules/onboarding/domain/repository/onboarding_repo.dart';
import 'package:fitness_app/modules/onboarding/domain/usecase/onboarding_use_case.dart';
import 'package:fitness_app/modules/onboarding/presentation/blocs/onboarding/onboarding_bloc.dart';
import 'package:fitness_app/modules/onboarding/presentation/routes/onboarding_view_initial_params.dart';

import 'package:fitness_app/modules/auth/data/datasource/login_remote_data_source.dart';
import 'package:fitness_app/modules/auth/data/datasource/login_remote_data_source_impl.dart';
import 'package:fitness_app/modules/auth/data/rest_api/login_rest_api_repo.dart';
import 'package:fitness_app/modules/auth/domain/repository/login_repo.dart';
import 'package:fitness_app/modules/auth/domain/usecase/login_use_case.dart';
import 'package:fitness_app/modules/auth/presentation/blocs/login/login_bloc.dart';
import 'package:fitness_app/modules/auth/presentation/routes/login_view_initial_params.dart';
import 'package:fitness_app/modules/auth/presentation/validator/login_validator.dart';

import 'package:fitness_app/modules/auth/data/datasource/register_remote_data_source.dart';
import 'package:fitness_app/modules/auth/data/datasource/register_remote_data_source_impl.dart';
import 'package:fitness_app/modules/auth/data/rest_api/register_rest_api_repo.dart';
import 'package:fitness_app/modules/auth/domain/repository/register_repo.dart';
import 'package:fitness_app/modules/auth/domain/usecase/register_use_case.dart';
import 'package:fitness_app/modules/auth/presentation/blocs/register/register_bloc.dart';
import 'package:fitness_app/modules/auth/presentation/routes/register_view_initial_params.dart';
import 'package:fitness_app/modules/auth/presentation/validator/register_validator.dart';

import 'package:fitness_app/modules/auth/data/datasource/gender_selection_remote_data_source.dart';
import 'package:fitness_app/modules/auth/data/datasource/gender_selection_remote_data_source_impl.dart';
import 'package:fitness_app/modules/auth/data/rest_api/gender_selection_rest_api_repo.dart';
import 'package:fitness_app/modules/auth/domain/repository/gender_selection_repo.dart';
import 'package:fitness_app/modules/auth/domain/usecase/gender_selection_use_case.dart';
import 'package:fitness_app/modules/auth/presentation/blocs/gender_selection/gender_selection_bloc.dart';
import 'package:fitness_app/modules/auth/presentation/routes/gender_selection_view_initial_params.dart';

void getInstance() {
  getIt = GetIt.instance;
  if (!getIt.isRegistered<NetworkService>()) {
    getIt.registerSingleton<NetworkService>(NetworkService());
  }
  if (!getIt.isRegistered<AppUrl>()) {
    getIt.registerSingleton<AppUrl>(AppUrl());
  }
  // <<<<<<<<<<<<<<<<<<<<<<<  Onboarding  >>>>>>>>>>>>>>>>>>>>>>>
  if (!getIt.isRegistered<OnboardingRemoteDataSource>()) {
    getIt.registerSingleton<OnboardingRemoteDataSource>(
      OnboardingRemoteDataSourceImpl(getIt(), getIt()),
    );
  }

  if (!getIt.isRegistered<OnboardingRepo>()) {
    getIt.registerSingleton<OnboardingRepo>(OnboardingRestApiRepo(getIt()));
  }

  if (!getIt.isRegistered<OnboardingUseCase>()) {
    getIt.registerSingleton<OnboardingUseCase>(OnboardingUseCase(getIt()));
  }

  if (!getIt.isRegistered<OnboardingBloc>()) {
    getIt.registerFactoryParam<
      OnboardingBloc,
      OnboardingViewInitialParams,
      dynamic
    >((params, _) => OnboardingBloc(params, getIt()));
  }

  // <<<<<<<<<<<<<<<<<<<<<<<  Login  >>>>>>>>>>>>>>>>>>>>>>>
  if (!getIt.isRegistered<LoginRemoteDataSource>()) {
    getIt.registerSingleton<LoginRemoteDataSource>(
      LoginRemoteDataSourceImpl(getIt(), getIt()),
    );
  }

  if (!getIt.isRegistered<LoginValidator>()) {
    getIt.registerSingleton<LoginValidator>(LoginValidator());
  }

  if (!getIt.isRegistered<LoginRepo>()) {
    getIt.registerSingleton<LoginRepo>(LoginRestApiRepo(getIt()));
  }

  if (!getIt.isRegistered<LoginUseCase>()) {
    getIt.registerSingleton<LoginUseCase>(LoginUseCase(getIt(), getIt()));
  }

  if (!getIt.isRegistered<LoginBloc>()) {
    getIt.registerFactoryParam<LoginBloc, LoginViewInitialParams, dynamic>(
      (params, _) => LoginBloc(params, getIt()),
    );
  }

  // <<<<<<<<<<<<<<<<<<<<<<<  Register  >>>>>>>>>>>>>>>>>>>>>>>
  if (!getIt.isRegistered<RegisterRemoteDataSource>()) {
    getIt.registerSingleton<RegisterRemoteDataSource>(
      RegisterRemoteDataSourceImpl(getIt(), getIt()),
    );
  }

  if (!getIt.isRegistered<RegisterValidator>()) {
    getIt.registerSingleton<RegisterValidator>(RegisterValidator());
  }

  if (!getIt.isRegistered<RegisterRepo>()) {
    getIt.registerSingleton<RegisterRepo>(RegisterRestApiRepo(getIt()));
  }

  if (!getIt.isRegistered<RegisterUseCase>()) {
    getIt.registerSingleton<RegisterUseCase>(RegisterUseCase(getIt(), getIt()));
  }

  if (!getIt.isRegistered<RegisterBloc>()) {
    getIt
        .registerFactoryParam<RegisterBloc, RegisterViewInitialParams, dynamic>(
          (params, _) => RegisterBloc(params, getIt()),
        );
  }

  // <<<<<<<<<<<<<<<<<<<<<<<  GenderSelection  >>>>>>>>>>>>>>>>>>>>>>>
  if (!getIt.isRegistered<GenderSelectionRemoteDataSource>()) {
    getIt.registerSingleton<GenderSelectionRemoteDataSource>(
      GenderSelectionRemoteDataSourceImpl(getIt(), getIt()),
    );
  }

  if (!getIt.isRegistered<GenderSelectionRepo>()) {
    getIt.registerSingleton<GenderSelectionRepo>(
      GenderSelectionRestApiRepo(getIt()),
    );
  }

  if (!getIt.isRegistered<GenderSelectionUseCase>()) {
    getIt.registerSingleton<GenderSelectionUseCase>(
      GenderSelectionUseCase(getIt()),
    );
  }

  if (!getIt.isRegistered<GenderSelectionBloc>()) {
    getIt.registerFactoryParam<
      GenderSelectionBloc,
      GenderSelectionViewInitialParams,
      dynamic
    >((params, _) => GenderSelectionBloc(params, getIt()));
  }
}
