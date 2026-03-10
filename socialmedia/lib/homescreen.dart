import 'package:flutter/material.dart';

void main() {
  runApp(const InstagramHome());
}

class InstagramHome extends StatelessWidget {
  const InstagramHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> stories = const [
    {"name": "Your story", "image": "https://picsum.photos/200?1"},
    {"name": "lowis.vuitton", "image": "https://picsum.photos/200?2"},
    {"name": "iiamdaniel17", "image": "https://picsum.photos/200?3"},
    {"name": "xlivizo", "image": "https://picsum.photos/200?4"},
  ];

  final List<Map<String, String>> posts = const [
    {
      "user": "john_doe",
      "image": "https://picsum.photos/600?1"
    },
    {
      "user": "john_doe",
      "image": "https://picsum.photos/600?2"
    },
    {
      "user": "mary_ann",
      "image": "https://picsum.photos/600?3"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    
    // Responsive breakpoints for laptop screens
    final isLaptop = screenWidth > 1200;
    final isTablet = screenWidth > 800 && screenWidth <= 1200;
    
    // Adjusted multipliers based on screen size
    double iconMultiplier = isLaptop ? 0.035 : (isTablet ? 0.045 : 0.06);
    double titleMultiplier = isLaptop ? 0.04 : (isTablet ? 0.05 : 0.065);
    double avatarMultiplier = isLaptop ? 0.04 : (isTablet ? 0.05 : 0.065);
    double textMultiplier = isLaptop ? 0.018 : (isTablet ? 0.022 : 0.025);
    double spacingMultiplier = isLaptop ? 0.008 : (isTablet ? 0.012 : 0.015);
    
    // Max content width for larger screens
    final maxContentWidth = isLaptop ? 600.0 : (isTablet ? 800.0 : double.infinity);
    
    return Scaffold(
      backgroundColor: Colors.black,

      // TOP BAR
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.add, size: screenWidth * iconMultiplier),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Create new post'),
                duration: Duration(milliseconds: 500),
                backgroundColor: Color(0xFF44ACFF),
              ),
            );
          },
        ),
        title: ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [Color(0xFF44ACFF), Color(0xFFFF3E9B)],
          ).createShader(bounds),
          child: Text(
            "Instagram",
            style: TextStyle(
              fontSize: screenWidth * titleMultiplier,
              fontFamily: 'Billabong',
            ),
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border, size: screenWidth * iconMultiplier),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('View notifications'),
                  duration: Duration(milliseconds: 500),
                  backgroundColor: Color(0xFF44ACFF),
                ),
              );
            },
          ),
          SizedBox(width: screenWidth * spacingMultiplier),
        ],
      ),

      // MAIN SCROLL VIEW
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: ListView(
            children: [

              // STORIES
              SizedBox(
                height: isLaptop ? 100 : (isTablet ? 110 : screenHeight * 0.11),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: stories.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: screenWidth * spacingMultiplier),
                      child: GestureDetector(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('View ${stories[index]["name"]}\'s story'),
                              duration: Duration(milliseconds: 500),
                              backgroundColor: Color(0xFF44ACFF),
                            ),
                          );
                        },
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.all(screenWidth * 0.004),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.pink,
                                    Colors.orange,
                                    Colors.yellow
                                  ],
                                ),
                              ),
                              child: CircleAvatar(
                                radius: isLaptop ? 35 : (isTablet ? 45 : screenWidth * avatarMultiplier),
                                backgroundImage:
                                    NetworkImage(stories[index]["image"]!),
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.004),
                            Text(
                              stories[index]["name"]!,
                              style: TextStyle(fontSize: isLaptop ? 12 : screenWidth * textMultiplier),
                              overflow: TextOverflow.ellipsis,
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const Divider(color: Colors.grey, height: 1),

              // POSTS
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // POST HEADER
                      ListTile(
                        contentPadding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
                        leading: CircleAvatar(
                          radius: isLaptop ? 22 : (isTablet ? 28 : screenWidth * 0.05),
                          backgroundImage:
                              NetworkImage("https://picsum.photos/100"),
                        ),
                        title: Text(posts[index]["user"]!, style: TextStyle(fontSize: isLaptop ? 14 : screenWidth * 0.032)),
                        trailing: Icon(Icons.more_vert, size: isLaptop ? 22 : screenWidth * 0.05),
                      ),

                      // IMAGE
                      AspectRatio(
                        aspectRatio: 1,
                        child: Image.network(posts[index]["image"]!, fit: BoxFit.cover),
                      ),

                      // ACTION BUTTONS
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.01, vertical: screenWidth * 0.01),
                        child: Row(
                          children: [
                            IconButton(
                              icon: Icon(Icons.favorite_border, size: isLaptop ? 24 : screenWidth * iconMultiplier),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Liked ${posts[index]["user"]}\'s post'),
                                    duration: Duration(milliseconds: 500),
                                    backgroundColor: Color(0xFF44ACFF),
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.chat_bubble_outline, size: isLaptop ? 24 : screenWidth * iconMultiplier),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Comment on ${posts[index]["user"]}\'s post'),
                                    duration: Duration(milliseconds: 500),
                                    backgroundColor: Color(0xFF44ACFF),
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.send, size: isLaptop ? 24 : screenWidth * iconMultiplier),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Share ${posts[index]["user"]}\'s post'),
                                    duration: Duration(milliseconds: 500),
                                    backgroundColor: Color(0xFF44ACFF),
                                  ),
                                );
                              },
                            ),
                            const Spacer(),
                            IconButton(
                              icon: Icon(Icons.bookmark_border, size: isLaptop ? 24 : screenWidth * iconMultiplier),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Save ${posts[index]["user"]}\'s post'),
                                    duration: Duration(milliseconds: 500),
                                    backgroundColor: Color(0xFF44ACFF),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
                        child: Text(
                          "View likes",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: isLaptop ? 14 : screenWidth * 0.032),
                        ),
                      ),

                      SizedBox(height: screenHeight * 0.02),
                    ],
                  );
                },
              )
            ],
          ),
        ),
      ),

      // BOTTOM NAV
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        iconSize: isLaptop ? 28 : (isTablet ? 35 : screenWidth * 0.065),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.play_circle_outline), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.send), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ""),
        ],
      ),
    );
  }
}
