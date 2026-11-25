class RegisterViewInitialParams {
  final String? gender;

  const RegisterViewInitialParams({this.gender});

  factory RegisterViewInitialParams.fromUri(Uri uri) =>
      RegisterViewInitialParams(gender: uri.queryParameters['gender']);

  factory RegisterViewInitialParams.fromExtra(Object? extra) {
    if (extra is RegisterViewInitialParams) return extra;
    if (extra is String) return RegisterViewInitialParams(gender: extra);
    return const RegisterViewInitialParams();
  }

  factory RegisterViewInitialParams.fromQuery(
    Map<String, String> queryParameters,
  ) => RegisterViewInitialParams(gender: queryParameters['gender']);
}
