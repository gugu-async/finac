import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:finac/src/feactures/transaction/presentation/screens/transaction_ticket_screen.dart';
import 'package:finac/src/feactures/transaction/presentation/widgets/expand_route_w.dart';
import 'package:finac/src/core/presentation/personalized_card.dart';
import 'package:finac/src/core/assets/app_assets.dart';
import 'package:finac/src/core/theme/app_colors.dart';
import 'package:finac/src/core/theme/app_theme.dart';
import 'package:finac/src/feactures/transaction/models/recipient_contact_model.dart';

class TransactionScreen extends StatelessWidget {
  final RecipientContactModel item;

  const TransactionScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final GlobalKey buttonKey = GlobalKey();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: .only(top: 10, left: 12, right: 12),
          child: Column(
            children: [
              Padding(
                padding: .only(top: 8, bottom: 20),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: SvgPicture.asset(
                        AppAssets.arrowLeft,
                        height: 15,
                        colorFilter: .mode(
                          Theme.of(context).iconTheme.color!,
                          .srcIn,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        "Send money",
                        textAlign: .center,
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontWeight: .bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: .circular(12),
                  color: Theme.of(context).cardColor,
                  boxShadow: [
                    AppTheme.shadowBox(Theme.of(context).shadowColor),
                  ],
                ),
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("From", style: Theme.of(context).textTheme.bodyMedium),
                    SizedBox(height: 10),
                    PersonalizedCard(
                      showRecipient: false,
                      it: null,
                      subtitleComponent: 3,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      child: Text(
                        "To",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    PersonalizedCard(
                      showRecipient: true,
                      it: item,
                      subtitleComponent: 2,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 25),
              Container(
                decoration: BoxDecoration(
                  borderRadius: .circular(12),
                  color: Theme.of(context).cardColor,
                  boxShadow: [
                    AppTheme.shadowBox(Theme.of(context).shadowColor),
                  ],
                ),
                padding: .symmetric(horizontal: 10, vertical: 15),
                child: Column(
                  mainAxisAlignment: .start,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      "Amount",
                      style: Theme.of(
                        context,
                      ).textTheme.bodyLarge!.copyWith(fontWeight: .bold),
                    ),
                    SizedBox(height: 7),
                    TextFormField(
                      decoration: InputDecoration(hintText: '\$ Enter amount'),
                      keyboardType: .number,
                      controller: TextEditingController(text: ''),
                    ),
                    Padding(
                      padding: .only(top: 23, bottom: 8),
                      child: Text(
                        "Note (Optional)",
                        style: Theme.of(
                          context,
                        ).textTheme.bodyLarge!.copyWith(fontWeight: .bold),
                      ),
                    ),
                    TextFormField(
                      keyboardType: .name,
                      decoration: InputDecoration(hintText: 'Enter note'),
                      controller: TextEditingController(text: ''),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: GestureDetector(
          key: buttonKey,
          onTap: () {
            // Simulacion de peticion
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return Image.asset(AppAssets.loading, height: 50);
              },
            );
            Future.delayed(Duration(seconds: 1), () {
              if (!context.mounted) return;
              Navigator.of(context).pop();
              Future.delayed(Duration(milliseconds: 200), () {
                final RenderBox renderBox =
                    buttonKey.currentContext!.findRenderObject() as RenderBox;
                final position = renderBox.localToGlobal(Offset.zero);
                final size = renderBox.size;
                if (!context.mounted) return;
                Navigator.of(context).push(
                  ExpandRouteW(
                    startPosition: position,
                    startSize: size,
                    child: TransactionTicketScreen(
                      amount: 32.00,
                      namePerson: item.name,
                    ),
                  ),
                );
              });
            });
          },
          child: Container(
            padding: EdgeInsets.all(13),
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.blue3,
            ),
            child: Text(
              "Send",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// class TransactionTicketPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     var paint = Paint()
//       ..color = AppColors.red
//       ..style = PaintingStyle.fill
//       ..strokeWidth = 6;

//     var path = Path()
//       ..moveTo(0, size.height * 0.4)
//       ..quadraticBezierTo(size.width*0.13, size.height*0.45, 0, size.height*0.49)
//       ..lineTo(0, size.height * 0.4)
//       // ..lineTo(0, size.height * 0.5)
//       ;

//     canvas.drawPath(path, paint);
//   }

//   @override
//   bool shouldRepaint(TransactionTicketPainter oldDelegate) => false;

//   @override
//   bool shouldRebuildSemantics(TransactionTicketPainter oldDelegate) => false;
// }
