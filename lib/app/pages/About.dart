import 'package:material_ui/material_ui.dart';

class About extends StatelessWidget {
  const About({super.key});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    spacing: 12.0,
    children: [
      Image(image: AssetImage('assets/splash_logo.png'), height: 50),
      Text('RILES PROTO\nbuild v2026.1204'),
      Text(
        'About',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
      ),
      Text("Created by Matthew Marcelo."),
      Text("Riles adheres to SciActive's human contribution policy 2 NE."),
      Image(image: AssetImage('assets/seal.png'), width: 120, height: 120),
      Text("Malm font family designed by Albert Zedrick Dela Cruz."),
      Text(
        'Special thanks to fellow researchers:\nJohann Hernandez\nArland Lulu\nBjorn Ng\nMark Yap',
      ),
      Text(
        'Inspired by:\nPublic Transport Victoria (PTV) app\nThe entire Japanese rail system\nWaze\nSakay.ph',
      ),
      Text(
        "Dedicated to my partner, Joyeuse, whom I'd rather be riding a train with right now.",
      ),
    ],
  );
}
