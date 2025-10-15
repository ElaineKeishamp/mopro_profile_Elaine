import 'package:flutter/material.dart';
import 'widget/profile_card.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Girly Profile',
      theme: ThemeData(
        fontFamily: 'Nunito',
        scaffoldBackgroundColor: const Color(0xFFFFF1F5), 
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFFFE4EC), 
                  Color(0xFFFCE1FF), 
                  Color(0xFFFFF8DC), 
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

         
          Positioned(
            top: 60,
            left: 20,
            child: Icon(Icons.star_rounded,
                color: Colors.pinkAccent.withOpacity(0.3), size: 50),
          ),
          Positioned(
            bottom: 100,
            right: 40,
            child: Icon(Icons.favorite_rounded,
                color: Colors.purpleAccent.withOpacity(0.3), size: 50),
          ),
          Positioned(
            top: 150,
            right: 30,
            child: Icon(Icons.wb_cloudy_rounded,
                color: Colors.yellowAccent.withOpacity(0.4), size: 60),
          ),

          
          Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 70),

                  
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purpleAccent.withOpacity(0.2),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 65,
                      backgroundColor: Color(0xFFFFCBE9),
                      backgroundImage:
                          AssetImage('assets/images/elainaa.jpg'),
                    ),
                  ),

                  const SizedBox(height: 20),

                  
                  Text(
                    'Elaine',
                    style: const TextStyle(
                      fontFamily: 'DancingScript',
                      fontSize: 34,
                      color: Color(0xFFE26BA5),
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Text(
                    'Informatics Engineering',
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
                  ),

                  const SizedBox(height: 30),

                 
                  const ProfileCard(
                    title: 'Name',
                    value: 'Elaine Keisha Marsaulina Pasaribu',
                    icon: Icons.person_outline,
                  ),
                  const ProfileCard(
                    title: 'NIM',
                    value: '241712057',
                    icon: Icons.badge_outlined,
                  ),
                  const ProfileCard(
                    title: 'KOM',
                    value: 'B',
                    icon: Icons.school_outlined,
                  ),
                  const ProfileCard(
                    title: 'Email',
                    value: 'ellunaa@gmail.com',
                    icon: Icons.mail_outline,
                  ),
                  const ProfileCard(
                    title: 'Hobby',
                    value: 'Watching Anime',
                    icon: Icons.favorite_outline,
                  ),

                  const SizedBox(height: 30),

                  
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD8B4FE),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      elevation: 8,
                      shadowColor: const Color(0xFFE1BEE7),
                    ),
                    child: const Text(
                      'Edit Profile',
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
