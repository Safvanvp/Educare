import 'package:flutter/material.dart';

class FeeItem {
  final String title;
  final String amount;
  final IconData? icon;

  FeeItem({
    required this.title,
    required this.amount,
    this.icon,
  });
}

class FeeStructureWidget extends StatelessWidget {
  final String? totalFee;
  final String? totalFeeDescription;
  final List<FeeItem> feeItems;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? cardBackgroundColor;
  final Color? accentColor;
  final TextStyle? titleStyle;
  final TextStyle? totalFeeStyle;
  final TextStyle? descriptionStyle;

  const FeeStructureWidget({
    Key? key,
    this.totalFee,
    this.totalFeeDescription,
    required this.feeItems,
    this.padding = const EdgeInsets.all(16),
    this.backgroundColor,
    this.cardBackgroundColor,
    this.accentColor = Colors.orange,
    this.titleStyle,
    this.totalFeeStyle,
    this.descriptionStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.yellow.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Fee Structure',
            style: titleStyle ??
                TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: accentColor,
                ),
          ),
          SizedBox(height: 20),
          if (totalFee != null) ...[
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: cardBackgroundColor ??
                    Color(0xFFFFF3C4), // Slightly darker cream
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color:
                        const Color.fromARGB(255, 80, 80, 80).withOpacity(0.3),
                    spreadRadius: 1,
                    blurRadius: 8,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.receipt_long_outlined,
                      color: accentColor,
                      size: 30,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    totalFee!,
                    style: totalFeeStyle ??
                        TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                  ),
                  SizedBox(height: 8),
                  if (totalFeeDescription != null)
                    Text(
                      totalFeeDescription!,
                      style: descriptionStyle ??
                          TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                      textAlign: TextAlign.center,
                    ),
                ],
              ),
            ),
            SizedBox(height: 24),
          ],
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 2.2,
            ),
            itemCount: feeItems.length,
            itemBuilder: (context, index) {
              return _buildFeeCard(feeItems[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFeeCard(FeeItem feeItem) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xFFFFF3C4),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '₹',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: accentColor,
                ),
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  feeItem.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text(
                  feeItem.amount,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
