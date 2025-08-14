import 'package:educare/widgets/details/basic_info_card.dart';
import 'package:educare/widgets/details/detai_appbar.dart';
import 'package:educare/widgets/details/fees_grid.dart';
import 'package:educare/widgets/details/image_grid.dart';
import 'package:educare/widgets/details/infrastructure_grid.dart';
import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget {
  final dynamic school;

  DetailsPage({
    this.school,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    print("School data: $school");
    print("School imageUrl: ${school?.imageUrl}");

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: DetailsAppBar(),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height / 2.5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25)),
                image: (school != null && school.imageUrl != null)
                    ? DecorationImage(
                        image: NetworkImage(school.imageUrl),
                        fit: BoxFit.cover,
                      )
                    : null,
                color: (school == null || school.imageUrl == null)
                    ? Colors.blue
                    : null,
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.3),
                      Colors.black.withOpacity(0.7),
                    ],
                    stops: [0.0, 0.6, 1.0],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Padding(
                          padding: const EdgeInsets.all(18.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(school?.name ?? "Unknown School",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold)),
                              Row(
                                children: [
                                  Icon(Icons.location_on,
                                      color: Colors.orange, size: 25),
                                  Text(
                                    school?.location ?? "Unknown Location",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 16),
                                  )
                                ],
                              ),
                              SizedBox(height: 10),
                              Row(
                                children: [
                                  Icon(Icons.star,
                                      color: Colors.orange, size: 25),
                                  SizedBox(width: 5),
                                  Text(
                                    school?.rating?.toString() ??
                                        "Unknown Rating",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 16),
                                  ),
                                  SizedBox(width: 25),
                                  Icon(Icons.local_taxi_rounded,
                                      color: Colors.orange, size: 25),
                                  SizedBox(width: 5),
                                  Text(
                                    school?.distance?.toString() ??
                                        "Unknown Distance",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 16),
                                  ),
                                  Spacer(),
                                  Container(
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                        color: Colors.orange.shade700,
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    child: Row(
                                      children: [
                                        Icon(Icons.call,
                                            color: Colors.white, size: 20),
                                        SizedBox(width: 5),
                                        Text(
                                          'Call Now',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ))
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
                padding: EdgeInsets.all(10),
                alignment: Alignment.center,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Text('Basic Info Images Fee Structure Contact Reviews')),
            SizedBox(height: 10),
            BasicInformationWidget(
              schoolType: 'Day School',
              grade: 'Nursery till 12th',
              language: 'English',
              sports: 'Football, Basketball',
              hasAC: false,
              hasTransport: false,
              transportAvailable: true,
              maxStudents: 'NA',
              affiliation: 'CBSE',
              smartClassAvailable: true,
              ageRange: '03 years+',
              establishedYear: '1965',
              hasIndoorFacilities: true,
              studentTeacherRatio: '30:1',
              hasOutdoorFacilities: true,
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: CustomImageGrid(
                title: 'Images',
                imageUrls: [
                  'https://picsum.photos/300/200?random=15',
                  'https://picsum.photos/300/200?random=16',
                  'https://picsum.photos/300/200?random=17',
                  'https://picsum.photos/300/200?random=18',
                  'https://picsum.photos/300/200?random=19',
                  'https://picsum.photos/300/200?random=20',
                  'https://picsum.photos/300/200?random=21',
                ],
                crossAxisCount: 3,
                maxRows: 2,
                aspectRatio: 1.0,
                spacing: 8.0,
                borderRadius: BorderRadius.circular(20),
                backgroundColor: Colors.grey.shade200,
                onImageTap: (imageUrl, index) {},
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                'Fee Structure',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: FeeStructureWidget(
                totalFee: '₹1,54,000/Year',
                totalFeeDescription: 'Includes tuition, lab, and library fees',
                feeItems: [
                  FeeItem(title: 'Admission Fee', amount: '₹25,000'),
                  FeeItem(title: 'Tuition Fee', amount: '₹1,00,000'),
                  FeeItem(title: 'Transport Fee', amount: '₹15,000'),
                  FeeItem(title: 'Books & Stationery', amount: '₹14,000'),
                ],
              ),
            ),
            SizedBox(height: 20),
            SchoolInfrastructureWidget(
              infrastructureItems: [
                InfrastructureItem(
                  title: 'Campus Size',
                  value: '10 acres',
                  icon: Icons.domain_outlined,
                ),
                InfrastructureItem(
                  title: 'Classrooms',
                  value: '40+',
                  icon: Icons.meeting_room_outlined,
                ),
                InfrastructureItem(
                  title: 'Laboratories',
                  value: 'Yes',
                  icon: Icons.science_outlined,
                ),
                InfrastructureItem(
                  title: 'Library',
                  value: 'Yes',
                  icon: Icons.local_library_outlined,
                ),
                InfrastructureItem(
                  title: 'Play Ground',
                  value: 'Yes',
                  icon: Icons.sports_soccer_outlined,
                ),
                InfrastructureItem(
                  title: 'Auditorium',
                  value: 'Yes',
                  icon: Icons.theater_comedy_outlined,
                ),
                InfrastructureItem(
                  title: 'Smart Board',
                  value: 'Yes',
                  icon: Icons.smart_display_outlined,
                ),
                InfrastructureItem(
                  title: 'CCTV',
                  value: 'Yes',
                  icon: Icons.videocam_outlined,
                ),
                InfrastructureItem(
                  title: 'Medical Room',
                  value: 'Yes',
                  icon: Icons.medical_services_outlined,
                ),
                InfrastructureItem(
                  title: 'Wi-Fi',
                  value: 'Yes',
                  icon: Icons.wifi_outlined,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
