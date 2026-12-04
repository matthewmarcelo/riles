import 'package:material_ui/material_ui.dart';

class PassengerInformationDisplay extends StatelessWidget {
  const PassengerInformationDisplay({super.key});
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
        // appBar: AppBar(
        //   leading: IconButton(
        //     icon: const Icon(Icons.arrow_back),
        //     onPressed: () {
        //       Navigator.of(context).pop();
        //     },
        //   ),
        // ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          spacing: 8.0,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              spacing: 8.0,
              children: [
                Container(
                  color: Color(0xFF202020),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MRT-3 (Yellow Line)',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Bound for YL11 - Ayala',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          //fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Next',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      Text(
                        'YL04 - Araneta Center-Cubao',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 450,
                  padding: const EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        Row(
                          spacing: 8,
                          children: [
                            Icon(Icons.circle, color: Colors.grey),
                            Text(
                              'YL01 - North Avenue',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          children: [
                            Icon(Icons.circle, color: Colors.grey),
                            Text(
                              'YL02 - Quezon Avenue',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          children: [
                            Icon(Icons.circle, color: Colors.grey),
                            Text(
                              'YL03 - GMA-Kamuning',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          children: [
                            Icon(Icons.expand_circle_down, color: Colors.red),
                            Text(
                              'YL04 - Araneta Center-Cubao',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          children: [
                            Icon(
                              Icons.circle_outlined,
                              color: Color(0xFFFDC42D),
                            ),
                            Text(
                              'YL05 - Santolan-Annapolis',
                              style: TextStyle(fontSize: 24),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          children: [
                            Icon(
                              Icons.circle_outlined,
                              color: Color(0xFFFDC42D),
                            ),
                            Text(
                              'YL06 - Ortigas',
                              style: TextStyle(fontSize: 24),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          children: [
                            Icon(
                              Icons.circle_outlined,
                              color: Color(0xFFFDC42D),
                            ),
                            Text(
                              'YL07 - Shaw Boulevard',
                              style: TextStyle(fontSize: 24),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          children: [
                            Icon(
                              Icons.circle_outlined,
                              color: Color(0xFFFDC42D),
                            ),
                            Text('YL08 - Boni', style: TextStyle(fontSize: 24)),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          children: [
                            Icon(
                              Icons.circle_outlined,
                              color: Color(0xFFFDC42D),
                            ),
                            Text(
                              'YL09 - Guadalupe',
                              style: TextStyle(fontSize: 24),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          children: [
                            Icon(
                              Icons.circle_outlined,
                              color: Color(0xFFFDC42D),
                            ),
                            Text(
                              'YL10 - Buendia',
                              style: TextStyle(fontSize: 24),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          children: [
                            Icon(Icons.location_on, color: Colors.red),
                            Text(
                              'YL11 - Ayala',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          children: [
                            Icon(Icons.circle_outlined, color: Colors.grey),
                            Text(
                              'YL12 - Magallanes',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          children: [
                            Icon(Icons.circle_outlined, color: Colors.grey),
                            Text(
                              'YL13 - Taft Avenue',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      FilledButton.icon(
                        onPressed: () =>
                            Navigator.of(context, rootNavigator: true).pop(),
                        icon: const Icon(Icons.check),
                        label: const Text('Finish Journey'),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 8,
                        children: [
                          FilledButton.icon(
                            onPressed: () => Navigator.of(
                              context,
                              rootNavigator: true,
                            ).pop(),
                            icon: const Icon(Icons.arrow_back),
                            label: const Text('Back to Selection'),
                          ),
                          FilledButton.icon(
                            onPressed: () => Navigator.of(
                              context,
                              rootNavigator: true,
                            ).pop(),
                            icon: const Icon(Icons.home),
                            label: const Text('Back to Home'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
