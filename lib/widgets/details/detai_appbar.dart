import 'package:flutter/material.dart';

class DetailsAppBar extends StatelessWidget {
  const DetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.orange.shade800,
      // backgroundColor: Colors.transparent,

      title: Text('Careers',
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 24, color: Colors.white)),
      centerTitle: false,
      iconTheme: IconThemeData(color: Colors.white),
      actions: [
        Container(
          margin: EdgeInsets.all(10),
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text('Book Demo'),
        ),
        Container(
          margin: EdgeInsets.only(right: 16),
          child: Icon(Icons.favorite),
        ),
        Container(
          margin: EdgeInsets.only(right: 16),
          child: Icon(Icons.share),
        ),
      ],
    );
  }
}
