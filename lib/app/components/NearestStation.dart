import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

class NearestStation extends StatefulWidget {
  const NearestStation({super.key});
  @override
  _NearestStationState createState() => _NearestStationState();
}

class _NearestStationState extends State<NearestStation> {
  late Future<Album> futureAlbum;

  @override
  void initState() {
    super.initState();
    futureAlbum = fetchAlbum();
  }

  void reloadState() {
    setState(() {
      futureAlbum = fetchAlbum();
    });
  }

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nearest Station',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
          ),
          FutureBuilder<Album>(
            future: futureAlbum,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return Text(snapshot.data!.name);
              } else if (snapshot.hasError) {
                return Text("${snapshot.error}");
              }
              return CircularProgressIndicator();
            },
          ),
          // FilledButton.icon(
          //   onPressed: () {
          //     createNearest().then((value) {
          //       setState(() {
          //         futureAlbum = fetchAlbum();
          //       });
          //     });
          //   },
          //   label: const Text('CREATE ENTRY'),
          // ),
          // FilledButton.icon(
          //   onPressed: () {
          //     createAlbum("GMA-Kamuning").then((value) {
          //       setState(() {
          //         futureAlbum = fetchAlbum();
          //       });
          //     });
          //   },
          //   label: const Text('UPDATE DB GMA-Kamuning'),
          // ),
          // FilledButton.icon(
          //   onPressed: () {
          //     createAlbum("Quezon Avenue").then((value) {
          //       setState(() {
          //         futureAlbum = fetchAlbum();
          //       });
          //     });
          //   },
          //   label: const Text('UPDATE DB Quezon Avenue'),
          // ),
          // FilledButton.icon(
          //   onPressed: () {
          //     deleteNearest().then((value) {
          //       setState(() {
          //         futureAlbum = fetchAlbum();
          //       });
          //     });
          //   },
          //   label: const Text('DELETE ENTRY'),
          // ),
        ],
      ),
    ),
  );
}

Future<Album> fetchAlbum() async {
  final response = await http.get(
    Uri.parse('http://127.0.0.1:6767/api/nearest'),
  );

  // Appropriate action depending upon the
  // server response
  if (response.statusCode == 200) {
    return Album.fromJson(json.decode(response.body));
  } else {
    throw Exception('Failed to load album');
  }
}

Future<int> createNearest() async {
  var response = await http.get(
    Uri.parse('http://127.0.0.1:6767/api/createNearest'),
  );
  if (response.statusCode == 200) {
    return response.statusCode;
  } else {
    throw Exception('Failed to load album');
  }
}

Future<int> deleteNearest() async {
  var response = await http.get(
    Uri.parse('http://127.0.0.1:6767/api/deleteNearest'),
  );
  if (response.statusCode == 200) {
    return response.statusCode;
  } else {
    throw Exception('Failed to load album');
  }
}

Future<http.Response> createAlbum(String name) {
  var response = http.post(
    Uri.parse('http://127.0.0.1:6767/api/nearest'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String, String>{'name': name}),
  );
  return response;
}

class Album {
  //final int userId;
  //final int id;
  final String name;

  Album({required this.name});

  factory Album.fromJson(Map<String, dynamic> json) {
    return Album(name: json['name']);
  }
}
