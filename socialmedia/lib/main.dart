import 'package:flutter/material.dart';
import 'homescreen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  
  final List<Widget> _screens = [
    HomeScreen(),
    ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLaptop = screenWidth > 1200;
    final isTablet = screenWidth > 800 && screenWidth <= 1200;
    
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF262626),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        iconSize: isLaptop ? 28 : (isTablet ? 35 : screenWidth * 0.065),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  final Color backgroundColor = Color(0xFF262626);
  final List<String> posts = [
    "https://picsum.photos/200?1",
    "https://picsum.photos/200?2",
    "https://picsum.photos/200?3",
    "https://picsum.photos/200?4",
    "https://picsum.photos/200?5",
    "https://picsum.photos/200?6",
  ];

  Widget statItem(BuildContext context, String number, String label, bool isLaptop) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Text(number, style: TextStyle(fontSize: isLaptop ? 18 : screenWidth * 0.045, fontWeight: FontWeight.bold)),
        SizedBox(height: 2),
        Text(label, style: TextStyle(color: Colors.grey, fontSize: isLaptop ? 12 : screenWidth * 0.028)),
      ],
    );
  }

  Widget actionButton(BuildContext context, String text, bool isLaptop) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('$text tapped'),
                duration: Duration(milliseconds: 500),
                backgroundColor: Color(0xFF44ACFF),
              ),
            );
          },
          borderRadius: BorderRadius.circular(6),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: isLaptop ? 4 : screenWidth * 0.008),
            padding: EdgeInsets.symmetric(vertical: isLaptop ? 8 : screenWidth * 0.025),
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(child: Text(text, style: TextStyle(fontSize: isLaptop ? 12 : screenWidth * 0.028))),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Responsive breakpoints for laptop screens
    final isLaptop = screenWidth > 1200;
    final isTablet = screenWidth > 800 && screenWidth <= 1200;
    
    // Max content width for larger screens
    final maxContentWidth = isLaptop ? 600.0 : (isTablet ? 800.0 : double.infinity);
    
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [Color(0xFF44ACFF), Color(0xFFFF3E9B)],
          ).createShader(bounds),
          child: Text(
            "FACEGRAM",
            style: TextStyle(
              fontSize: isLaptop ? 24 : (isTablet ? 32 : screenWidth * 0.055),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        backgroundColor: backgroundColor,
        elevation: 0,
        actions: [
          Icon(Icons.menu, size: isLaptop ? 24 : (isTablet ? 30 : screenWidth * 0.06)),
          SizedBox(width: isLaptop ? 15 : screenWidth * 0.03)
        ],
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: SingleChildScrollView(
            child: Column(
              children: [

                // Profile Info
                Padding(
                  padding: EdgeInsets.all(isLaptop ? 20 : screenWidth * 0.04),
                  child: Row(
                    children: [

                      CircleAvatar(
                        radius: isLaptop ? 40 : (isTablet ? 55 : screenWidth * 0.1),
                        backgroundImage: NetworkImage(
                            "https://picsum.photos/200"),
                      ),

                      SizedBox(width: isLaptop ? 20 : screenWidth * 0.04),

                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            statItem(context, "928", "posts", isLaptop),
                            statItem(context, "11K", "followers", isLaptop),
                            statItem(context, "7K", "friends", isLaptop),
                          ],
                        ),
                      )
                    ],
                  ),
                ),

                // Name
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isLaptop ? 20 : screenWidth * 0.04),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Jeremy Donato",
                      style: TextStyle(fontSize: isLaptop ? 18 : (isTablet ? 24 : screenWidth * 0.04), fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                SizedBox(height: isLaptop ? 15 : screenWidth * 0.03),

                // Buttons
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isLaptop ? 20 : screenWidth * 0.04),
                  child: Row(
                    children: [
                      actionButton(context, "Edit profile", isLaptop),
                      actionButton(context, "Share profile", isLaptop),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Add friend tapped'),
                                duration: Duration(milliseconds: 500),
                                backgroundColor: Color(0xFF44ACFF),
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(6),
                          child: Container(
                            padding: EdgeInsets.all(isLaptop ? 10 : screenWidth * 0.025),
                            decoration: BoxDecoration(
                              color: Colors.grey[800],
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Icon(Icons.person_add, size: isLaptop ? 20 : (isTablet ? 28 : screenWidth * 0.05)),
                          ),
                        ),
                      )
                    ],
                  ),
                ),

                SizedBox(height: isLaptop ? 20 : screenWidth * 0.04),

                // Tabs
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                      onTap: () {},
                      child: Icon(Icons.grid_on, size: isLaptop ? 28 : (isTablet ? 38 : screenWidth * 0.07)),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Icon(Icons.video_library_outlined, size: isLaptop ? 28 : (isTablet ? 38 : screenWidth * 0.07)),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Icon(Icons.person_outline, size: isLaptop ? 28 : (isTablet ? 38 : screenWidth * 0.07)),
                    ),
                  ],
                ),

                SizedBox(height: isLaptop ? 10 : screenWidth * 0.02),

                // Posts Grid
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: posts.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 2,
                    mainAxisSpacing: 2,
                  ),
                  itemBuilder: (context, index) {
                    return Image.network(
                      posts[index],
                      fit: BoxFit.cover,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: backgroundColor,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        iconSize: isLaptop ? 28 : (isTablet ? 35 : screenWidth * 0.065),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.play_circle_outline), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.send), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }
}
