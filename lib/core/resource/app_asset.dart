class AppAsset {
  AppAsset._internal();
  static final AppAsset _instance = AppAsset._internal();

  factory AppAsset() {
    return _instance;
  }
  static const String imageUrl = 'assets/images';
  static const String iconUrl = 'assets/icons';
  
  
  //Images
  static const String applogo = '$imageUrl/app_logo.png';
  static const String logoShade = '$imageUrl/logo_shade.png';
  static const String onboardingOne = '$imageUrl/onboarding_one.jpg';
  static const String onboardingTwo = '$imageUrl/onboarding_two.jpg';
  static const String onboardingThree = '$imageUrl/onboarding_three.jpg';
  static const String male = '$imageUrl/male.png';
  static const String female = '$imageUrl/female.png';
  static const String flag = '$imageUrl/flag.png';

  
  //Icons
  static String back = '$iconUrl/back.svg';
  static String eye = '$iconUrl/eye.svg';
  static String eyeOff = '$iconUrl/eye-off.svg';
  static String image = '$iconUrl/image.svg';
  static String email = '$iconUrl/email.svg';
  static String arrow = '$iconUrl/arrow.svg';
  // static String flag = '$iconUrl/flag.svg';

}
