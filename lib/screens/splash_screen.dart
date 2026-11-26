import 'package:flutter/material.dart';
import 'package:space/core/app_colors.dart';
import 'package:space/screens/home_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: Colors.black),
          Positioned(
            left: -200,
            top: 50,
            child: Image.asset("assets/images/planet1.png", width: 500),
          ),
          Positioned(
            left: 20,
            bottom: 270,
            
            child: Text(
              "Explore\nThe\nUniverse ",
              
              textAlign: TextAlign.left,
              style: TextStyle(
                color: Colors.white,
                fontSize: 45,
                wordSpacing: 0,
                fontWeight: .bold,
              ),
            ),
          ),
         
          Positioned(
            left: 20,
            right: 20,
            bottom: 50,

            child: SizedBox(
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.pink,
                  shape: RoundedRectangleBorder(borderRadius: .circular(50),),
                ),
              
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()),);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Explore",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: .bold,
                      ),
                    ),
              
                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
