import 'package:material_ui/material_ui.dart';

import './HomeScreen.dart';
import './About.dart';
import './Stations.dart';

class HomeFrame extends StatefulWidget {
  const HomeFrame({super.key});
  @override
  _HomeFrameState createState() => _HomeFrameState();
}

class _HomeFrameState extends State<HomeFrame> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    Stations(),
    Center(child: Text('Profile Screen')),
    About(),
  ];

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Riles';
    return MaterialApp(
      title: appTitle,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Malm',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Image.asset('assets/bar_logo.png', fit: BoxFit.cover),
        ),
        body: Padding(
          padding: const EdgeInsets.all(32.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [_screens[_selectedIndex]],
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex, // Highlight the selected tab
          onTap: (index) {
            setState(() {
              _selectedIndex = index; // Update selected index
            });
          },
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.train), label: 'Stations'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
            BottomNavigationBarItem(icon: Icon(Icons.info), label: 'About'),
          ],
        ),
      ),
    );
  }
}
