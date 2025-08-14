import 'package:flutter/material.dart';

class CustomImageGrid extends StatelessWidget {
  final List<String> imageUrls;
  final String? title;
  final int crossAxisCount;
  final int maxRows;
  final double aspectRatio;
  final double spacing;
  final EdgeInsetsGeometry padding;
  final BorderRadius? borderRadius;
  final Function(String imageUrl, int index)? onImageTap;
  final Color? backgroundColor;
  final TextStyle? titleStyle;

  const CustomImageGrid({
    Key? key,
    required this.imageUrls,
    this.title,
    this.crossAxisCount = 2,
    this.maxRows = 3,
    this.aspectRatio = 1.2,
    this.spacing = 12.0,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius,
    this.onImageTap,
    this.backgroundColor,
    this.titleStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final maxImages = crossAxisCount * maxRows;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        borderRadius: borderRadius ?? BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: titleStyle ??
                  TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
            ),
            SizedBox(height: 16),
          ],
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: spacing,
              mainAxisSpacing: spacing,
              childAspectRatio: aspectRatio,
            ),
            itemCount:
                imageUrls.length > maxImages ? maxImages : imageUrls.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: onImageTap != null
                    ? () => onImageTap!(imageUrls[index], index)
                    : null,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: borderRadius ?? BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: borderRadius ?? BorderRadius.circular(12),
                    child: Image.network(
                      imageUrls[index],
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: Colors.grey.shade200,
                          child: Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey.shade300,
                          child: Icon(Icons.error, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
          if (imageUrls.length > maxImages) ...[
            SizedBox(height: 12),
            Center(
              child: Text(
                '+${imageUrls.length - maxImages} more images',
                style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
