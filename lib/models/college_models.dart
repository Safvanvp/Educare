import 'package:flutter/material.dart';

class CollegeItem {
  final String imageUrl;
  final String name;
  final double rating;
  final double distance;

  CollegeItem({
    required this.imageUrl,
    required this.name,
    required this.rating,
    required this.distance,
  });
}

class CollegeModels {
  final List<CollegeItem> colleges = [
    CollegeItem(
      imageUrl:
          "https://akm-img-a-in.tosshub.com/indiatoday/christ-university-647_120117034241.jpg?VersionId=cmDSu_NEhPdwKwuk1TasLSsKElRMeRyv",
      name: "Christ University",
      rating: 4.7,
      distance: 3.2,
    ),
    CollegeItem(
      imageUrl:
          "https://th-i.thgim.com/public/incoming/qr4i69/article66914599.ece/alternates/LANDSCAPE_1200/sjim.jpg",
      name: "St. Joseph's College",
      rating: 4.5,
      distance: 4.1,
    ),
    CollegeItem(
      imageUrl:
          "https://upload.wikimedia.org/wikipedia/commons/thumb/0/06/Columbus%2C_Ohio_JJ_39.jpg/500px-Columbus%2C_Ohio_JJ_39.jpg",
      name: "Mount Carmel College",
      rating: 4.6,
      distance: 2.8,
    ),
    CollegeItem(
      imageUrl:
          "https://miro.medium.com/v2/resize:fit:1200/1*TuvrykXSZBdMd5UttgamTw.jpeg",
      name: "BMS College of Engineering",
      rating: 4.4,
      distance: 5.0,
    ),
    CollegeItem(
      imageUrl: "https://i.ytimg.com/vi/-We7aO_07W4/maxresdefault.jpg",
      name: "RV College of Engineering",
      rating: 4.8,
      distance: 6.3,
    ),
    CollegeItem(
      imageUrl:
          "https://www.presidencycollege.ac.in/uploads/home/banner_images/1660891050_9c1c3062c95e9f55cfc4.webp",
      name: "Presidency College",
      rating: 4.3,
      distance: 3.7,
    ),
    CollegeItem(
      imageUrl:
          "https://blog.careerguide.com/wp-content/uploads/2023/10/jain-college.jpg",
      name: "Jain University",
      rating: 4.2,
      distance: 4.5,
    ),
  ];
}
