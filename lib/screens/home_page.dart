import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:wallpaper_setter/screens/full_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List images = [];
  int page_no = 1;
  @override
  void initState() {
    super.initState();
    fetchApi();
  }

  fetchApi() async {
    await http
        .get(
          Uri.parse('https://api.pexels.com/v1/curated?per_page=80'),
          headers: {
            'Authorization':
                'DlQ3rmP2eZgFoe7Ir2IfuT9iRUZIxQFRUieiUuxHemZBeQ8UY9JnXKyK',
          },
        )
        .then((value) {
          Map result = jsonDecode(value.body);
          setState(() {
            images = result['photos'];
          });
          print(images[0]);
        });
  }

  loadMore() async {
    setState(() {
      page_no += 1;
    });
    String url =
        'https://api.pexels.com/v1/curated?per_page=80&page=' +
        page_no.toString();
    await http
        .get(
          Uri.parse(url),
          headers: {
            'Authorization':
                'DlQ3rmP2eZgFoe7Ir2IfuT9iRUZIxQFRUieiUuxHemZBeQ8UY9JnXKyK',
          },
        )
        .then((value) {
          Map result = jsonDecode(value.body);
          setState(() {
            images.addAll(result['photos']);
          });
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Container(
              // height: 100,
              // width: double.infinity,
              margin: EdgeInsets.all(8),
              child: GridView.builder(
                itemCount: images.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 2,
                  childAspectRatio: 2 / 3,
                  mainAxisSpacing: 2,
                ),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return FullScreen(imageUrl: images[index]['src']['large2x']);
                          },
                        ),
                      );
                    },
                    child: Container(
                      color: Colors.white,
                      child: Image.network(
                        images[index]['src']['tiny'],
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          InkWell(
            onTap: () {
              loadMore();
            },
            child: Container(
              height: 70,
              width: double.infinity,
              color: Colors.white,
              child: Center(child: Text('Load More')),
            ),
          ),
        ],
      ),
    );
  }
}
