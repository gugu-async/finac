
import 'package:finac/src/core/assets/app_assets.dart';
import 'package:finac/src/feactures/home/models/transaction_model.dart';

class Transactions {
  static List<TransactionModel> info = [
    TransactionModel(
      icon: AppAssets.vimeo,
      title: 'Subscription payments',
      timeDate: '20 May, 13:28',
      amount: -20.00,
    ),
    TransactionModel(
      icon: AppAssets.youtube,
      title: 'Creator payments',
      timeDate: '20 May, 10:32',
      amount: 12.99,
    ),
    TransactionModel(
      icon: AppAssets.paypal,
      title: 'Purchase payments',
      timeDate: '20 May, 09:24',
      amount: -32.00,
    ),
  ];
}
