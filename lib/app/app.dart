import 'package:material_ui/material_ui.dart';

import './pages/HomeFrame.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Riles',
    debugShowCheckedModeBanner: false,
    home: const LoadingScreen(),
  );
}

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    // LOADING CODE
    //
    // Future.delayed(const Duration(milliseconds: 5000), () {
    //   Navigator.push(
    //     context,
    //     MaterialPageRoute<void>(builder: (context) => const HomeScreen()),
    //   );
    // });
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
        //appBar: AppBar(title: const Text(appTitle)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              spacing: 8.0,
              children: [
                Image(image: AssetImage('assets/splash_logo.png')),
                Text(
                  'DID YOU KNOW?',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                ),
                Text(
                  'MRT-3 and LRT-2 has 50% discounted rates for all passengers right now!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 20),
                Text(
                  'RILES PROTO\nPROOF OF CONCEPT\nbuild v2026.1204.1516',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  'Project by Matthew Lawrence Marcelo',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 20),
                // Text(
                //   'The Metro Manila Subway is being dug underground right now below you. Good luck!',
                //   textAlign: TextAlign.center,
                //   style: TextStyle(fontSize: 16),
                // ),
                FilledButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const HomeFrame(),
                    ),
                  ),
                  label: const Text('ENTER PROTOTYPE'),
                  icon: const Icon(Icons.arrow_forward),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
