import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiCalling extends StatefulWidget {
  const ApiCalling({super.key});

  @override
  State<ApiCalling> createState() => _ApiCallingState();
}

class _ApiCallingState extends State<ApiCalling> {
  List fetchdatas = [];

  getValue() async {
    String url = 'https://jsonplaceholder.typicode.com/posts';

    var saranapi = await http.get(Uri.parse(url));

    if (saranapi.statusCode == 200) {
      // print('hi saran ');
      setState(() {
        try {
          fetchdatas = jsonDecode(saranapi.body);
        } catch (e) {
          print('JSON error: $e');
        }
      });
    }
  }

  @override
  void initState() {
    getValue();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.orange),
      ),
      body: ListView.builder(
          scrollDirection: Axis.vertical,
          itemCount: fetchdatas.length,
          itemBuilder: (ctx, i) {
            return Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0, top: 5.0),
              child: Card(
                elevation: 5.0,
                child: ListTile(
                  title: Text(
                    fetchdatas[i]["title"],
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
                  ),
                  subtitle: Text(fetchdatas[i]["body"]),
                ),
              ),
            );
          }),
    );
  }
}
