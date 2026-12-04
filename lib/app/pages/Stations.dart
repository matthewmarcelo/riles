import 'package:material_ui/material_ui.dart';

class Stations extends StatelessWidget {
  const Stations({super.key});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    spacing: 8.0,
    children: [
      Text(
        'Stations',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
      ),
      Text("Lorem ipsum dolor sit amet."),
    ],
  );
}
