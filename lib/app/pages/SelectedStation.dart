import 'package:material_ui/material_ui.dart';

import '../components/Route1.dart';
import '../components/Route2.dart';

class SelectedStation extends StatelessWidget {
  const SelectedStation({super.key});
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
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            spacing: 8.0,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                spacing: 8.0,
                children: [
                  Text(
                    'YL11 - Ayala',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  ),
                  Text("Makati, Metro Manila", textAlign: TextAlign.center),
                  SizedBox(height: 8),
                  Route1(),
                  Route2(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
