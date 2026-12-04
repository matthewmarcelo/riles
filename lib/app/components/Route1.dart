import 'package:material_ui/material_ui.dart';

import '../pages/PassengerInformationDisplay.dart';

class Route1 extends StatelessWidget {
  const Route1({super.key});
  @override
  Widget build(BuildContext context) => InkWell(
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: 4,
              children: [
                Icon(Icons.train),
                Text(
                  'MRT-3 Southbound',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            SizedBox(height: 4),
            Row(
              spacing: 16,
              children: [
                Row(
                  children: [
                    Icon(Icons.person, size: 20),
                    SizedBox(width: 4),
                    Text('₱24'),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.elderly, size: 20),
                    Icon(Icons.accessible, size: 20),
                    Icon(Icons.school, size: 20),
                    SizedBox(width: 4),
                    Text('₱19'),
                  ],
                ),
                Spacer(),
                Text('35 min'),
              ],
            ),
            SizedBox(height: 8),
            Text('YL03 - GMA-Kamuning'),
            Text('YL11 - Ayala'),
          ],
        ),
      ),
    ),
    onTap: () => Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => const PassengerInformationDisplay(),
      ),
    ),
  );
}
