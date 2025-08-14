import 'package:flutter/material.dart';

class SchoolItem {
  final String imageUrl;
  final String name;
  final double rating;
  final double distance;
  final String? location;

  SchoolItem({
    required this.imageUrl,
    required this.name,
    required this.rating,
    required this.distance,
    this.location,
  });
}

class SchoolListModel {
  final List<SchoolItem> schools = [
    SchoolItem(
      imageUrl: "https://picsum.photos/300/200?random=1",
      name: "Canadian International School",
      location: "Toronto, Canada",
      rating: 4.8,
      distance: 2.5,
    ),
    SchoolItem(
      imageUrl: "https://picsum.photos/300/200?random=2",
      name: "Greenwood High",
      location: "Bangalore, India",
      rating: 4.7,
      distance: 3.0,
    ),
    SchoolItem(
      imageUrl: "https://picsum.photos/300/200?random=3",
      name: "Oakridge International",
      location: "Hyderabad, India",
      rating: 4.6,
      distance: 4.2,
    ),
    SchoolItem(
      imageUrl: "https://picsum.photos/300/200?random=4",
      name: "Indus International",
      location: "Bangalore, India",
      rating: 4.9,
      distance: 5.1,
    ),
    SchoolItem(
      imageUrl: "https://picsum.photos/300/200?random=5",
      name: "National Public School",
      location: "Bangalore, India",
      rating: 4.5,
      distance: 3.4,
    ),
    SchoolItem(
      imageUrl: "https://picsum.photos/300/200?random=6",
      name: "Inventure Academy",
      location: "Bangalore, India",
      rating: 4.7,
      distance: 6.2,
    ),
    SchoolItem(
      imageUrl: "https://picsum.photos/300/200?random=7",
      name: "Stonehill International",
      location: "Bangalore, India",
      rating: 4.4,
      distance: 7.8,
    ),
  ];
}
