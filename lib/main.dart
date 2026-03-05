import 'dart:developer';
import 'package:flutter_animated_button/flutter_animated_button.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(ScreenOne());
}

class ScreenOne extends StatelessWidget {
  ScreenOne({super.key});

  List catigories = ['Most popular', 'Historical', 'Beaches', 'Family'];
  List images = [
    'images/All_Gizah_Pyramids.jpg',
    'https://upload.wikimedia.org/wikipedia/commons/thumb/6/61/Great_Blue_Hole.jpg/500px-Great_Blue_Hole.jpg'
    'images/best-things-to-do-in-Siwa-Oasis-egypt-4.jpg',
    'https://www.pyramidsdaytour.com/wp-content/uploads/2025/07/Egypt-Luxor-Temple1-SH.jpg',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKD-vwe3jjMBXOuiuIoIOVNy8jBsxg5wcJ_g&s'

  ];
  List title = [
    'Giza Pyramids',
    'Blue Hole',
    'Siwa Oasis',
    'Luxor Temple',
    'Nubian Village',
  ];
  List subTitle = [
    'Cairo, Egypt',
    'Dahab, Sinai',
    'Matrouh, Egypt',
    'Luxor, Egypt',
    'Aswan, Egypt',
  ];
  List num = [20, 50, 40, 35, 45];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'Hi, Omar 👋',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                  fontWeight: .bold,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Explore Egypt",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  CircleAvatar(
                    foregroundImage: AssetImage('images/mayar.webp'),
                  ),
                ],
              ),
            ],
          ),
        ),
        backgroundColor: Colors.grey.shade100,
        body: Padding(
          padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: .horizontal,
                  itemCount: catigories.length,
                  itemBuilder: (context, i) => Row(
                    children: [
                      MaterialButton(
                        height: 60,
                        shape: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: i == 0
                              ? BorderSide.none
                              : BorderSide(color: Colors.green, width: 2),
                        ),
                        color: i == 0 ? Colors.green : Colors.white,
                        onPressed: () {
                          log(catigories[i]);
                        },
                        child: Text(
                          catigories[i],
                          style: TextStyle(
                            fontWeight: .bold,
                            fontSize: 20,
                            color: i == 0 ? Colors.white : Colors.green,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Popular Destinations',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 27,
                  fontWeight: .bold,
                ),
              ),
              Container(
                child: SizedBox(
                  height: 650,
                  child: ListView.builder(
                    itemCount: images.length,
                    itemBuilder: (context, i) => Card(
                      child: Column(
                        children: [
                          (i == 0 || i == 2)
                              ? Image.asset(images[i], fit: BoxFit.cover)
                              : Image.network(images[i], fit: BoxFit.cover),
                          ListTile(
                            title: Text(
                              title[i],
                              style: TextStyle(fontWeight: .bold, fontSize: 25),
                            ),
                            subtitle: Text(
                              subTitle[i],
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 17,
                                fontWeight: .bold,
                              ),
                            ),
                            trailing: AnimatedButton(
                              height: 70,
                              width: 130,
                              text: 'Book\$ ${num[i]}',
                              isReverse: true,
                              transitionType: TransitionType.LEFT_TO_RIGHT,
                              textStyle: TextStyle(
                                fontWeight: .bold,
                                fontSize: 20,
                                color: Colors.blue[900],
                              ),
                              backgroundColor: Colors.green,
                              borderColor: Colors.white,
                              borderRadius: 50,
                              borderWidth: 2,
                              onPress: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}