import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TestApiListScreen(),
    );
  }
}

class TestApiListScreen extends StatefulWidget {
  const TestApiListScreen({super.key});

  @override
  _TestApiListScreenState createState() => _TestApiListScreenState();
}

class _TestApiListScreenState extends State<TestApiListScreen> {
  List<dynamic> postList = [];
  bool isLoading = false;

  Future<void> loadPosts() async {
    setState(() {
      isLoading = true;
    });

    final url = Uri.parse("https://jsonplaceholder.typicode.com/posts");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      List decodedData = json.decode(response.body);

      setState(() {
        postList = decodedData.take(7).toList();
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
      print("Failed to load posts");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("TestApiList"),
        centerTitle: true,
        foregroundColor: const Color.fromARGB(255, 7, 11, 255),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            ElevatedButton(onPressed: loadPosts, child: Text("LoadList")),

            SizedBox(height: 20),

            isLoading
                ? CircularProgressIndicator()
                : Expanded(
                    child: ListView.builder(
                      itemCount: postList.length,
                      itemBuilder: (context, index) {
                        final item = postList[index];
                        return Card(
                          margin: EdgeInsets.only(bottom: 12),
                          child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "User: ${item["userId"]}",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 5),
                                Text("Title: ${item["title"]}"),
                                SizedBox(height: 5),
                                Text("Comments: ${item["body"]}"),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
