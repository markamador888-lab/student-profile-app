import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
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
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> openGithub() async {
    final Uri url = Uri.parse(
      'https://github.com/markamador888-lab/student-profile-app',
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'My Student Profile',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 30, bottom: 20),
              decoration: const BoxDecoration(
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
                  const CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage('assets/pfp.jpg'),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Mark Christian S. Amador',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Text(
                    '"Mork"',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      const Padding(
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
                      const Divider(),

                      const ListTile(
                        leading: Icon(
                          Icons.cake,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Age'),
                        subtitle: Text('21 years old'),
                      ),

                      const ListTile(
                        leading: Icon(
                          Icons.calendar_today,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Birthday'),
                        subtitle: Text('September 12, 2004'),
                      ),

                      const ListTile(
                        leading: Icon(
                          Icons.home,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Address'),
                        subtitle: Text('Mamatid, Cabuyao, Laguna'),
                      ),

                      const ListTile(
                        leading: Icon(
                          Icons.favorite,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Hobby'),
                        subtitle: Text('Coding and PC games'),
                      ),

                      const ListTile(
                        leading: Icon(
                          Icons.format_quote,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Motto'),
                        subtitle: Text(
                          "Don't do to others what you don't want done to you.",
                        ),
                      ),

                      const ListTile(
                        leading: Icon(
                          Icons.school,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Course/Program'),
                        subtitle: Text('BS Information Technology'),
                      ),

                      const Row(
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

            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      const Padding(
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
                      const Divider(),

                      const ListTile(
                        leading: Icon(
                          Icons.menu_book,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Favorite Subject'),
                        subtitle: Text(
                          'Mobile Application Development',
                        ),
                      ),

                      const ListTile(
                        leading: Icon(
                          Icons.code,
                          color: Colors.deepPurple,
                        ),
                        title: Text('Programming Language'),
                        subtitle: Text('Dart and Java'),
                      ),

                      const ListTile(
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

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.email),
                  label: const Text('Contact Me'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                ),

                const SizedBox(width: 10),

                TextButton.icon(
                  onPressed: openGithub,
                  icon: const Icon(
                    Icons.code,
                    color: Colors.deepPurple,
                  ),
                  label: const Text(
                    'My Github',
                    style: TextStyle(
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 10,
              ),
              child: Image.asset(
                'assets/logo.png',
                height: 120,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}