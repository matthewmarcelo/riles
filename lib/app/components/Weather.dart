import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

class Weather extends StatefulWidget {
  const Weather({super.key});
  @override
  _WeatherState createState() => _WeatherState();
}

class _WeatherState extends State<Weather> {
  late Future<Album> futureAlbum;

  @override
  void initState() {
    super.initState();
    futureAlbum = fetchAlbum();
  }

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Weather',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
          ),
          FutureBuilder<Album>(
            future: futureAlbum,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return Column(
                  children: [
                    Text(snapshot.data!.temp),
                    Text(snapshot.data!.title),
                  ],
                );
              } else if (snapshot.hasError) {
                return Text("${snapshot.error}");
              }
              return CircularProgressIndicator();
            },
          ),
          // Text.rich(
          //   TextSpan(
          //     text: 'Days Present: ',
          //     style: TextStyle(fontSize: 16),
          //     children: <TextSpan>[
          //       TextSpan(
          //         text: '5',
          //         style: TextStyle(fontWeight: FontWeight.bold),
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    ),
  );
}

Future<Album> fetchAlbum() async {
  final response = await http.get(Uri.parse('http://127.0.0.1:6767/api/test'));

  // Appropriate action depending upon the
  // server response
  if (response.statusCode == 200) {
    return Album.fromJson(json.decode(response.body));
  } else {
    throw Exception('Failed to load album');
  }
}

class Album {
  final int userId;
  final String temp;
  final String title;

  Album({required this.userId, required this.temp, required this.title});

  factory Album.fromJson(Map<String, dynamic> json) {
    return Album(
      userId: json['userId'],
      temp: json['temp'],
      title: json['title'],
    );
  }
}
