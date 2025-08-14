import 'dart:ui';

import 'package:educare/screens/home_screen.dart';
import 'package:educare/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Introduction extends StatefulWidget {
  const Introduction({super.key});

  @override
  State<Introduction> createState() => _IntroductionState();
}

class _IntroductionState extends State<Introduction> {
  final PageController _pageController = PageController();
  bool _onLastPage = false;

  void completeIntro(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  final List<Map<String, String>> pages = [
    {
      'image': 'Assets/images/1280px-Clock_block_rgs.jpg',
      'title': 'Find Perfect Schools',
      'subtitle': 'Discover the best educational institutions for your child',
    },
    {
      'image': 'Assets/images/1_EMu53cY-bTub_3PbmfVHng.jpg',
      'title': 'Compare Features',
      'subtitle': 'Easily compare schools by curriculum, facilities, and fees',
    },
    {
      'image':
          'Assets/images/657d8950704ec3bbd1340e7e_Hero_Konzept_827x1028px.jpg',
      'title': 'Direct Applications',
      'subtitle': 'Apply to schools directly through our platform',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() => _onLastPage = index == pages.length - 1);
            },
            children: pages.map((page) => intro(page)).toList(),
          ),
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                border: Border.all(
                  color: Colors.white.withOpacity(0.5),
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Builder(
                          builder: (context) {
                            final currentPage = _pageController.hasClients
                                ? (_pageController.page?.round() ?? 0)
                                : 0;
                            return Text(
                              pages[currentPage]['title']!,
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 20),
                        Builder(
                          builder: (context) {
                            final currentPage = _pageController.hasClients
                                ? (_pageController.page?.round() ?? 0)
                                : 0;
                            return Text(
                              pages[currentPage]['subtitle']!,
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white70,
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 20),
                        _onLastPage
                            ? Center(
                                child: GestureDetector(
                                  onTap: () {
                                    completeIntro(context);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      'Get Started',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            : Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  TextButton(
                                    onPressed: () {
                                      _pageController
                                          .jumpToPage(pages.length - 1);
                                    },
                                    child: Text(
                                      'Skip',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      _pageController.nextPage(
                                        duration: Duration(milliseconds: 300),
                                        curve: Curves.easeIn,
                                      );
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text('Next'),
                                    ),
                                  ),
                                ],
                              ),
                        SizedBox(height: 20),
                        SmoothPageIndicator(
                          controller: _pageController,
                          count: pages.length,
                          effect: WormEffect(
                            dotColor: Colors.white38,
                            activeDotColor: Colors.white,
                            dotHeight: 12,
                            dotWidth: 12,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget intro(Map<String, String> page) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(page['image']!),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
