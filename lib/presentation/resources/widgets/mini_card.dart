import 'package:flutter/material.dart';

import '../../../common/extensions.dart';
import '../resources.dart';

class MiniCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final double amount;
  final double opacity;
  final Color iconColor;
  final Color iconBackgroundColor;

  const MiniCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.amount,
    required this.opacity,
    required this.iconColor,
    required this.iconBackgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white.withOpacity(opacity),
      margin: EdgeInsets.all(8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 10 * opacity,
      child: Container(
        padding: EdgeInsets.all(12),
        width: 178,
        height: 110,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: iconBackgroundColor.withOpacity(opacity),
              ),
              child: Icon(icon, color: iconColor.withOpacity(opacity)),
            ),
            SizedBox(
              height: 12,
            ),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey.withOpacity(opacity),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Text(
              amount.toCurrencyFormat(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.black.withOpacity(opacity),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
