import 'package:finac/src/core/theme/app_theme.dart';
import 'package:finac/src/feactures/transaction/presentation/widgets/label_w.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:finac/src/core/assets/app_assets.dart';
import 'package:finac/src/core/theme/app_colors.dart';
import 'package:finac/src/feactures/transaction/presentation/painter/rounded_rect_painter.dart';
import 'package:intl/intl.dart';

class TransactionTicketScreen extends StatelessWidget {
  final double amount;
  final String namePerson;
  const TransactionTicketScreen({
    super.key,
    required this.amount,
    required this.namePerson,
  });

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: SvgPicture.asset(
            AppAssets.arrowLeft,
            height: 20,
            colorFilter: .mode(AppColors.white, BlendMode.srcIn),
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: .all(20),
            child: CustomPaint(
              painter: RoundedRectPainter(context: context),
              child: Container(
                height: MediaQuery.sizeOf(context).height * 0.6,
                width: .infinity,
                padding: .only(top: 20, left: 10, right: 10, bottom: 15),
                child: Column(
                  children: [
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.22,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: .center,
                            children: [
                              Container(
                                padding: .all(10),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  shape: .circle,
                                  boxShadow: [
                                    AppTheme.shadowBox(
                                      Theme.of(context).shadowColor,
                                    ),
                                  ],
                                ),
                                child: SvgPicture.asset(
                                  AppAssets.check,
                                  height: 70,
                                ),
                              ),
                              SizedBox(width: 20),
                              Column(
                                children: [
                                  Text(
                                    "Successful",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                  Text(
                                    "transaction",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          RichText(
                            text: TextSpan(
                              text: 'You\'ve sent',
                              style: Theme.of(context).textTheme.titleLarge,
                              children: [
                                TextSpan(
                                  text: ' \$$amount ',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                TextSpan(text: 'to'),
                              ],
                            ),
                          ),

                          Text(
                            namePerson,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ],
                      ),
                    ),
                    Container(height: 40),
                    LabelW(
                      textRight: "Date",
                      textLeft:
                          "${DateFormat('hh:mm a').format(now)}  ${DateFormat('dd MM, yyyy').format(now)}",
                    ),
                    LabelW(textRight: "Type", textLeft: "Spei"),
                    LabelW(textRight: "Nominal", textLeft: "\$$amount"),
                    LabelW(textRight: "Fee", textLeft: "Free"),
                    Container(
                      padding: EdgeInsets.all(13),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 12,
                      ),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: AppColors.blue3,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            AppAssets.share,
                            height: 18,
                            colorFilter: ColorFilter.mode(
                              AppColors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            "Share detail transfer",
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyLarge!
                                .copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
