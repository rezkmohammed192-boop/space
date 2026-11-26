import 'package:flutter/material.dart';
import 'package:space/core/app_colors.dart';
import 'package:space/screens/plane_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, String>> planets = [
    {
      "name": "Mercury",
      "title": "Earth: Our Blue Marble",
      "image": "assets/images/mercury.png",
      "about":
          "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.",
      "distance": "149,598,026",
      "day": "23.93",
      "year": "1",
      "radius": "6.371",
      "mass": "5.972 × 10²⁴",
      "gravity": "9.81",
      "surface": "5.10 × 10⁸",
    },
    {
      "name": "Venus",
      "title": "",
      "image": "assets/images/venus.png",
      "about": "",
      "distance": "149,598,026",
      "day": "23.93",
      "year": "1",
      "radius": "6.371",
      "mass": "5.972 × 10²⁴",
      "gravity": "9.81",
      "surface": "5.10 × 10⁸",
    },
    {
      "name": "Earth",
      "title": "",
      "image": "assets/images/earth.png",
      "about": "",
      "distance": "149,598,026",
      "day": "23.93",
      "year": "1",
      "radius": "6.371",
      "mass": "5.972 × 10²⁴",
      "gravity": "9.81",
      "surface": "5.10 × 10⁸",
    },
    {
      "name": "Mars",
      "title": "",
      "image": "assets/images/mars.png",
      "about": "",
      "distance": "149,598,026",
      "day": "23.93",
      "year": "1",
      "radius": "6.371",
      "mass": "5.972 × 10²⁴",
      "gravity": "9.81",
      "surface": "5.10 × 10⁸",
    },
    {
      "name": "Jupiter",
      "title": "",
      "image": "assets/images/jupitar.png",
      "about": "",
      "distance": "149,598,026",
      "day": "23.93",
      "year": "1",
      "radius": "6.371",
      "mass": "5.972 × 10²⁴",
      "gravity": "9.81",
      "surface": "5.10 × 10⁸",
    },
    {
      "name": "Saturn",
      "title": "",
      "image": "assets/images/saturn.png",
      "about": "",
      "distance": "149,598,026",
      "day": "23.93",
      "year": "1",
      "radius": "6.371",
      "mass": "5.972 × 10²⁴",
      "gravity": "9.81",
      "surface": "5.10 × 10⁸",
    },
    {
      "name": "Uranus",
      "title": "",
      "image": "assets/images/uranus.png",
      "about": "",
      "distance": "149,598,026",
      "day": "23.93",
      "year": "1",
      "radius": "6.371",
      "mass": "5.972 × 10²⁴",
      "gravity": "9.81",
      "surface": "5.10 × 10⁸",
    },
    {
      "name": "Neptone",
      "title": "",
      "image": "assets/images/neptune.png",
      "about": "",
      "distance": "149,598,026",
      "day": "23.93",
      "year": "1",
      "radius": "6.371",
      "mass": "5.972 × 10²⁴",
      "gravity": "9.81",
      "surface": "5.10 × 10⁸",
    },
    {
      "name": "Sun",
      "title": "",
      "image": "assets/images/sun.png",
      "about": "",
      "distance": "149,598,026",
      "day": "23.93",
      "year": "1",
      "radius": "6.371",
      "mass": "5.972 × 10²⁴",
      "gravity": "9.81",
      "surface": "5.10 × 10⁸",
    },
  ];
  int currenrIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.asset(
                      "assets/images/moon.png",
                      width: double.infinity,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 20,
                    left: 0,
                    right: 0,
                    child: Container(
                      alignment: .center,
                      child: Text(
                        "Explore",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Align(
                alignment: .centerLeft,
                child: Text(
                  "Which planet\nwould you like to explore?",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 25),
              Expanded(
                child: Center(
                  child: Image.asset(
                    planets[currenrIndex]["image"]!,
                    height: 250,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.pink,
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          if (currenrIndex == 0) {
                            currenrIndex = planets.length - 1;
                          } else {
                            currenrIndex--;
                          }
                        });
                      },
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                  Text(
                    planets[currenrIndex]["name"]!,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.pink,
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          if (currenrIndex == 0) {
                            currenrIndex = planets.length - 1;
                          } else {
                            currenrIndex++;
                          }
                        });
                      },
                      icon: Icon(Icons.arrow_forward, color: Colors.white),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.pink,
                    shape: RoundedRectangleBorder(borderRadius: .circular(30)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            PlaneDetailsScreen(planet: planets[currenrIndex]),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        "Explore ${planets[currenrIndex]["name"]}",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),

                      Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
