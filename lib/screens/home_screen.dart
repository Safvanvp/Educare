import 'package:educare/models/college_models.dart';
import 'package:educare/models/grid_models.dart';
import 'package:educare/models/school_models.dart';

import 'package:educare/screens/school_details_page.dart';
import 'package:educare/widgets/app_bar.dart';
import 'package:educare/widgets/drawer.dart';
import 'package:educare/widgets/home/category_grid.dart';
import 'package:educare/widgets/home/category_row.dart';
import 'package:educare/widgets/home/horizontal_list.dart';
import 'package:educare/widgets/home/item_card.dart';
import 'package:educare/widgets/home/location_row.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCity = "Bangalore";
  final List<String> cities = ["Bangalore", "Mumbai", "Delhi", "Chennai"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Careers',
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {},
          ),
          CircleAvatar(
            backgroundImage: AssetImage(
              'Assets/images/1_EMu53cY-bTub_3PbmfVHng.jpg',
            ),
          ),
          SizedBox(
            width: 10,
          )
        ],
      ),
      drawer: CustomDrawer(userName: "Test", userEmail: "test@gmail.com"),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: LocationGreetingRow(
                selectedLocation: selectedCity,
                locations: cities,
                username: "Anoop",
                onLocationChanged: (value) {
                  setState(() {
                    selectedCity = value!;
                  });
                },
              ),
            ),
            SizedBox(height: 10),
            Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search for Schools, Courses ...',
                  border: InputBorder.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text("Categories",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CategoryGrid(items: GridModels().categories),
            ),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: CategoryRow(categoryName: 'Featured Schools'),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CustomHorizontalList(
                itemCount: SchoolListModel().schools.length,
                itemWidth: 180,
                itemBuilder: (context, index) {
                  final school = SchoolListModel().schools[index];
                  print(
                      "Navigating with school: ${school.name}, Image: ${school.imageUrl}");
                  return SchoolCard(
                    imageUrl: school.imageUrl,
                    name: school.name,
                    rating: school.rating,
                    distance: school.distance,
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailsPage(
                              school: school,
                            ),
                          ));
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: CategoryRow(categoryName: 'Colleges'),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CustomHorizontalList(
                itemCount: CollegeModels().colleges.length,
                itemWidth: 180,
                itemBuilder: (context, index) {
                  final college = CollegeModels().colleges[index];
                  return SchoolCard(
                    imageUrl: college.imageUrl,
                    name: college.name,
                    rating: college.rating,
                    distance: college.distance,
                    onTap: () {},
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: CategoryRow(categoryName: 'Residential School near me'),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CustomHorizontalList(
                itemCount: SchoolListModel().schools.length,
                itemWidth: 180,
                itemBuilder: (context, index) {
                  final school = SchoolListModel().schools[index];
                  return SchoolCard(
                    imageUrl: school.imageUrl,
                    name: school.name,
                    rating: school.rating,
                    distance: school.distance,
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailsPage(
                              school: school,
                            ),
                          ));
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
