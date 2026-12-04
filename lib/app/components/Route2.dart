import 'package:material_ui/material_ui.dart';

class Route2 extends StatelessWidget {
  const Route2({super.key});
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
                Icon(Icons.directions_bus),
                Text(
                  'EDSA Carousel Southbound',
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
            Text('E10 - Kamuning'),
            Text('E17 - Ayala (One Ayala)'),
          ],
        ),
      ),
    ),
    onTap: () {},
  );
}
