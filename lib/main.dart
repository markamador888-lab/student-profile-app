import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.deepPurple,
      ),
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text('My Student Profile'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 30, bottom: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.deepPurple,
                    Colors.purpleAccent,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage('assets/pfp.jpg'),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Mark Christian S. Amador',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '"Mork"',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 5, bottom: 5),
                        child: Text(
                          'Personal Information',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.cake, color: Colors.deepPurple),
                        title: Text('Age'),
                        subtitle: Text('21 years old'),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.calendar_today,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Birthday'),
                        subtitle: Text('September 12, 2004'),
                      ),
                      ListTile(
                        leading: Icon(Icons.home, color: Colors.deepPurple),
                        title: Text('Address'),
                        subtitle: Text('Mamatid, Cabuyao, Laguna'),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.favorite,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Hobby'),
                        subtitle: Text('Coding and PC games'),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.format_quote,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Motto'),
                        subtitle: Text(
                          "Don't do to others what you don't want done to you.",
                        ),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.school,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Course/Program'),
                        subtitle: Text('BS Information Technology'),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: ListTile(
                              leading: Icon(
                                Icons.stairs,
                                color: Colors.deepPurple,
                              ),
                              title: Text('Year Level'),
                              subtitle: Text('3rd Year'),
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              leading: Icon(
                                Icons.groups,
                                color: Colors.deepPurple,
                              ),
                              title: Text('Section'),
                              subtitle: Text('3IT-A'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 5, bottom: 5),
                        child: Text(
                          'Academic Information',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(
                          Icons.menu_book,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Favorite Subject'),
                        subtitle: Text(
                          'Mobile Application Development',
                        ),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.code,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Programming Language'),
                        subtitle: Text('Dart and Java'),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.build,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Technical Skill'),
                        subtitle: Text('PC Repair'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.email),
                  label: Text('Contact Me'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                ),
                SizedBox(width: 10),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.code,
                    color: Colors.deepPurple,
                  ),
                  label: Text(
                    'My Github',
                    style: TextStyle(
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Image.asset(
                'assets/logo.png',
                height: 120,
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}