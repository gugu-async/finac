import 'package:finac/src/core/assets/app_assets.dart';
import 'package:finac/src/feactures/data/models/menu_option_model.dart';

class MenuOptions {
  static List<MenuOptionModel> infoNav = [
    MenuOptionModel(icon: AppAssets.home, title: 'Home'),
    MenuOptionModel(icon: AppAssets.cards, title: 'Cards'),
    MenuOptionModel(icon: AppAssets.analytics, title: 'Analytics'),
    MenuOptionModel(icon: AppAssets.savings, title: 'Savings'),
    MenuOptionModel(icon: AppAssets.account, title: 'Account'),
  ];
  static List<MenuOptionModel> financialOverview = [
    MenuOptionModel(icon: AppAssets.addGoup, title: 'Linked Accounts'),
    MenuOptionModel(icon: AppAssets.petCare, title: 'Active Savings Goals'),
    MenuOptionModel(icon: AppAssets.cashback, title: 'Cashback Summary'),
  ];
  static List<MenuOptionModel> securitySettings = [
    MenuOptionModel(icon: AppAssets.changePassword, title: 'Change Password'),
    MenuOptionModel(icon: AppAssets.authentication, title: 'Two-Factor Authentication'),
    MenuOptionModel(icon: AppAssets.faceId, title: 'Fingerprint/Face ID'),
  ];
}
