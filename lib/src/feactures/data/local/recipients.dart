import 'package:finac/src/core/assets/app_assets.dart';
import 'package:finac/src/feactures/transaction/models/recipient_contact_model.dart';

class Recipients {
  static List<RecipientContactModel> info = [
    RecipientContactModel(
      id: "1",
      photo: AppAssets.profile1,
      name: "Darlene Robertson",
      bankIcon: AppAssets.hsb,
      bankName: "HSB",
      accountNumber: "121 2123 34",
    ),
    RecipientContactModel(
      id: "2",
      photo: AppAssets.profile2,
      name: "Dianne Russell",
      bankIcon: AppAssets.jago,
      bankName: "JAGO",
      accountNumber: "2342 4567 45",
    ),
    RecipientContactModel(
      id: "3",
      photo: AppAssets.profile3,
      name: "Marvin McKinney",
      bankIcon: AppAssets.nubank,
      bankName: "NUBANK",
      accountNumber: "4563 6789 01",
    ),

    RecipientContactModel(
      id: "4",
      photo: AppAssets.profile4,
      name: "Theresa Webb",
      bankIcon: AppAssets.santander,
      bankName: "SANTADER",
      accountNumber: "7924 1234 19",
    ),
  ];
}
