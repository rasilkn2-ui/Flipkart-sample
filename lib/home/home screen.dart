//HOME SCREAN
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class FlipkartHomeUI extends StatelessWidget {
  const FlipkartHomeUI({super.key});

  @override
  Widget build(BuildContext context) {
    bool brandMall = false;

    final List<String> bannerImages = [
      'assets/images/banner1.jpeg',
      'assets/images/banner2.jpeg',
      'assets/images/banner3.jpeg',
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 22, 139, 235),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.shopping_bag, color: Colors.white),
                          SizedBox(width: 5),
                          Text(
                            "Flipkart",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 231, 227, 227),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.local_grocery_store,
                            color: const Color.fromARGB(255, 25, 136, 227),
                          ),
                          SizedBox(width: 5),
                          Text(
                            "Grocery",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12),

              
              Row(
                children: [
                  Column(
                    children: [
                      Text("Brand Mall", style: TextStyle(fontSize: 10)),
                      SizedBox(height: 3),
                      Container(
                        width: 60,
                        height: 28,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: brandMall ? Colors.blue : Colors.grey,
                        ),
                        child: Row(
                          children: [
                            Align(
                              alignment: brandMall
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              "OFF",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(137, 28, 5, 5),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 10),

                  // 🔹 Search Bar
                  Expanded(
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 10),
                          Icon(Icons.search, color: Colors.grey[600]),
                          SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: "Search for products",
                                hintStyle: TextStyle(color: Colors.grey[600]),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 15),

              
              CarouselSlider(
                options: CarouselOptions(
                  height: 180,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 0.9,
                ),
                items: bannerImages.map((imagePath) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  );
                }).toList(),
              ),

              SizedBox(height: 15),

              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildFeatureIcon(
                    "assets/icons/circle-svgrepo-com.svg",
                    "SuperCoin",
                    badgeText: "711",
                  ),
                  buildFeatureIcon(
                    "assets/icons/coupon-svgrepo-com.svg",
                    "Coupons",
                  ),
                  buildFeatureIcon("assets/icons/plus-svgrepo-com.svg", "Plus"),
                  buildFeatureIcon(
                    "assets/icons/credit-card-pay-svgrepo-com.svg",
                    "Credit",
                  ),
                  buildFeatureIcon(
                    "assets/icons/group-people-team-svgrepo-com.svg",
                    "Group Buy",
                  ),
                ],
              ),

              SizedBox(height: 20),

              // 🔹 Offer Cards
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildOfferCard(
                    imagePath: 'assets/images/lap.jpeg',
                    text: "Laptop Deals || From ₹14,900",
                  ),
                  buildOfferCard(
                    imagePath: 'assets/images/nuutrition.jpeg',
                    text: "Extra ₹75 Off || Sale is live",
                  ),
                  buildOfferCard(
                    imagePath: 'assets/images/watch.jpeg',
                    text: "BT Calling || Sale Price ₹1,499",
                  ),
                ],
              ),

              SizedBox(height: 20),
              Text(
                "Recently Viewed Stores",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),

              // 🔹 Recently Viewed Stores
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    buildRecentlyViewedItem('assets/images/mob1.webp'),
                    buildRecentlyViewedItem('assets/images/mob2.webp'),
                    buildRecentlyViewedItem('assets/images/mob3.webp'),
                    buildRecentlyViewedItem('assets/images/mob4.webp'),
                    buildRecentlyViewedItem('assets/images/mob5.webp'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Offer Card Widget
  Widget buildOfferCard({required String imagePath, required String text}) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: Offset(2, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              child: Image.asset(
                imagePath,
                height: 70,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  
  Widget buildFeatureIcon(String svgPath, String title, {String? badgeText}) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 27,
              backgroundColor: Colors.grey.shade100,
              child: SvgPicture.asset(svgPath, height: 40, width: 40),
            ),
            if (badgeText != null)
              Positioned(
                top: -4,
                right: -8,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    badgeText,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 6),
        Text(
          title,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

// 🔹 Recently Viewed Widget
Widget buildRecentlyViewedItem(String imagePath) {
  return Container(
    margin: EdgeInsets.only(right: 10),
    width: 120,
    height: 140,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.5),
          blurRadius: 6,
          offset: Offset(2, 3),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
      ),
    ),
  );
}