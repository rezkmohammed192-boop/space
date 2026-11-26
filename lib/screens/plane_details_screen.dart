import 'package:flutter/material.dart';
import 'package:space/core/app_colors.dart';

class PlaneDetailsScreen extends StatelessWidget {
  const PlaneDetailsScreen({super.key, required this.planet});
  final Map<String, dynamic> planet;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                    child: Image.asset(
                      "assets/images/moon.png",
                      width: double.infinity,
                      height: 170,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 20,
                    left: 20,
                    child: CircleAvatar(
                      backgroundColor: AppColors.pink,
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 25,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text(
                        planet["name"],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: .bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                planet["title"],
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: .bold,
                ),
              ),
              SizedBox(height: 20),
              Image.asset(planet["image"], height: 260),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: .centerLeft,
                  child: Text(
                    "About",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: .bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  planet["about"],
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    height: 2,
                  ),
                ),
              ),
              SizedBox(height: 25),
              info("Distance from Sun", planet["distance"]),
              info("Length of Day", planet["day"]),
              info("Orbital Period", planet["year"]),
              info("Radius", planet["radius"]),
              info("Mass", planet["mass"]),
              info("Gravity", planet["gravity"]),
              info("Surface Area", planet["surface"]),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget info(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: .bold,
              ),
            ),
          ),
          Text(value, style: TextStyle(color: Colors.white, fontSize: 16)),
        ],
      ),
    );
  }
}
