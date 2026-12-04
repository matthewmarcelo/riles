import 'package:material_ui/material_ui.dart';

import '../components/Weather.dart';
import '../components/NearestStation.dart';
import './SelectedStation.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    spacing: 8.0,
    children: [
      // Text(
      //   'HOME SCREEN',
      //   textAlign: TextAlign.center,
      //   style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
      // ),
      // Text(
      //   'Lorem ipsum dolor sit amet',
      //   textAlign: TextAlign.center,
      //   style: TextStyle(fontSize: 16),
      // ),
      Weather(),
      NearestStation(),
      //Spacer(),
      SizedBox(height: 50),
      FilledButton.icon(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (context) => const SelectedStation(),
          ),
        ),
        icon: const Icon(Icons.train),
        label: const Text('YL11 - Ayala'),
      ),
      FilledButton.icon(
        onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
        icon: const Icon(Icons.directions_bus),
        label: const Text('E06 - SM North EDSA'),
      ),
      SearchBar(
        //controller: controller,
        padding: const WidgetStatePropertyAll<EdgeInsets>(
          EdgeInsets.symmetric(horizontal: 16.0),
        ),
        hintText: "Search station or location...",
        onTap: () {
          // controller.openView();
        },
        onChanged: (_) {
          // controller.openView();
        },
        leading: const Icon(Icons.search),
      ),
      SizedBox(height: 50),
      FilledButton.icon(
        onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
        icon: const Icon(Icons.arrow_back),
        label: const Text('Back to Splash'),
      ),
    ],
  );
}
