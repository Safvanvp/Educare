import 'package:flutter/material.dart';

class InfrastructureItem {
  final String title;
  final String value;
  final IconData icon;

  InfrastructureItem({
    required this.title,
    required this.value,
    required this.icon,
  });
}

class SchoolInfrastructureWidget extends StatelessWidget {
  final List<InfrastructureItem> infrastructureItems;
  final String? title;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? cardBackgroundColor;
  final Color? accentColor;
  final Color? iconBackgroundColor;
  final TextStyle? titleStyle;
  final TextStyle? itemTitleStyle;
  final TextStyle? itemValueStyle;
  final double? spacing;
  final double? cardPadding;

  const SchoolInfrastructureWidget({
    Key? key,
    required this.infrastructureItems,
    this.title = 'School Infrastructure',
    this.padding = const EdgeInsets.all(16),
    this.backgroundColor,
    this.cardBackgroundColor = Colors.white,
    this.accentColor = Colors.orange,
    this.iconBackgroundColor,
    this.titleStyle,
    this.itemTitleStyle,
    this.itemValueStyle,
    this.spacing = 16.0,
    this.cardPadding = 16.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? Color(0xFFFFF8E1), // Light cream background
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Title
          if (title != null)
            Text(
              title!,
              style: titleStyle ?? TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: accentColor,
              ),
            ),
          SizedBox(height: spacing!),

          // Infrastructure items grid
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: spacing!,
              mainAxisSpacing: spacing!,
              childAspectRatio: 1.1,
            ),
            itemCount: infrastructureItems.length,
            itemBuilder: (context, index) {
              return _buildInfrastructureCard(infrastructureItems[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildInfrastructureCard(InfrastructureItem item) {
    return Container(
      padding: EdgeInsets.all(cardPadding!),
      decoration: BoxDecoration(
        color: cardBackgroundColor,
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon container
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: iconBackgroundColor ?? Color(0xFFFFF3C4),
              shape: BoxShape.circle,
            ),
            child: Icon(
              item.icon,
              color: Colors.brown.shade700,
              size: 24,
            ),
          ),
          SizedBox(height: 12),
          
          // Title
          Text(
            item.title,
            style: itemTitleStyle ?? TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 4),
          
          // Value
          Text(
            item.value,
            style: itemValueStyle ?? TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
