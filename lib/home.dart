import 'package:coffee_app/detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class homePage extends StatefulWidget {
  const homePage({super.key});

  @override
  State<homePage> createState() => _homePageState();
}

class _homePageState extends State<homePage> {
  final List<String> categories = [
    "All Coffee",
    "Machiato",
    "Latte",
    "Americanoo",
  ];
  int selectedIndex = 0;

  final List<Map<String, dynamic>> eShop = [
    {
      "name": "Caffee Mocha",
      "category": "Deep Foam",
      "price": '\$ 4.53',
      "image": "assets/images/cofee2.png",
      "rating": 4.9,
    },
    {
      "name": "Flat White",
      "category": "Espersso",
      "price": '\$ 4.53',
      "image": "assets/images/coffee3.png",
      "rating": 4.9,
    },
    {
      "name": "Hamburger",
      "category": "Chicken Burger",
      "price": '\$ 4.53',
      "image": "assets/images/coffee3.png",
      "rating": 4.9,
    },
    {
      "name": "Hamburger",
      "category": "Fried Chicken Burger",
      "price": '\$ 4.53',
      "image": "assets/images/coffee3.png",
      "rating": 4.9,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        height: 75,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16), topRight: Radius.circular(16)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 12,
              spreadRadius: 2,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
                icon: Image.asset(
                  'assets/images/Home (1).png',
                  width: 28,
                  height: 28,
                ),
                onPressed: () {}),
            IconButton(
                icon: Image.asset(
                  'assets/images/Icon (1).png',
                  width: 24,
                  height: 24,
                ),
                onPressed: () {}),
            IconButton(
                icon: Image.asset(
                  'assets/images/Bag.png',
                  width: 24,
                  height: 24,
                ),
                onPressed: () {}),
            IconButton(
                icon: Image.asset(
                  'assets/images/Notification.png',
                  width: 24,
                  height: 24,
                ),
                onPressed: () {}),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            height: 250,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [
                  Color.fromARGB(255, 17, 17, 17),
                  Color.fromARGB(255, 49, 49, 49)
                ])),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 36, left: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8, top: 8),
                  child: Text(
                    'Location',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                        color: Color.fromARGB(255, 162, 162, 162),
                        fontSize: 14),
                  ),
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Text(
                        'Bilzen, Tanjungbalai',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    SizedBox(
                      width: 4,
                    ),
                    Image.asset('assets/images/Arrow - Down 2.png',
                        color: Color.fromARGB(255, 216, 216, 216))
                    /*Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white,
                      )*/
                  ],
                ),
                SizedBox(
                  height: 24,
                ),
                Row(
                  children: [
                    Container(
                      height: 52,
                      width: 265,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12)),
                      child: TextField(
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color.fromARGB(255, 42, 42, 42),
                          hintText: 'search coffee',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ), // fillColor: Colors.black54,
                          hintStyle: TextStyle(
                              color: Color.fromARGB(255, 162, 162, 162),
                              fontSize: 14),
                          prefixIcon: Container(
                            width: 16,
                            height: 16,
                            margin: EdgeInsets.all(16),
                            child: Image.asset(
                              'assets/images/search.png',
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Container(
                      height: 52,
                      width: 52,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Color.fromARGB(255, 198, 124, 78)),
                      child: Image.asset('assets/images/Icon.png'),
                    )
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  height: 140,
                  width: 352,
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(16)),
                  child: Image.asset('assets/images/Banner.png'),
                ),
                SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: SizedBox(
                    height: 30,
                    child: ListView.builder(
                      itemCount: categories.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        bool isSelected = selectedIndex == index;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Color.fromARGB(255, 198, 124, 78)
                                  : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: isSelected
                                      ? Color.fromARGB(255, 198, 124, 78)
                                      : Colors.grey.shade100),
                            ),
                            child: Center(
                              child: Text(
                                categories[index],
                                style: TextStyle(
                                  color:
                                      isSelected ? Colors.white : Colors.black,
                                  fontSize: 16,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                //SizedBox(
                // height: 20,
                ////),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: 8,
                    ),
                    child: GridView.builder(
                        itemCount: eShop.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 20,
                          childAspectRatio: 0.72,
                        ),
                        itemBuilder: (context, index) {
                          final shop = eShop[index];

                          return Align(
                            alignment: Alignment.center,
                            child: SizedBox(
                              width: 160,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color.fromARGB(255, 242, 242, 242)
                                          .withOpacity(0.8),
                                      spreadRadius: 2,
                                      blurRadius: 5,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Stack(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(6.0),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            child: Image.asset(
                                              shop["image"],
                                              //height: 140,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top: 8,
                                          right: 8,
                                          child: Container(
                                            padding: EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: Colors.black54
                                                  .withOpacity(0.2),
                                              borderRadius: BorderRadius.only(
                                                  topRight: Radius.circular(12),
                                                  bottomLeft:
                                                      Radius.circular(24)),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(Icons.star,
                                                    color: Color.fromARGB(
                                                        255, 251, 190, 33),
                                                    size: 14),
                                                SizedBox(width: 2),
                                                Text(
                                                  shop["rating"].toString(),
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 12),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 6),
                                            child: Text(
                                              shop["name"],
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            shop["category"],
                                            style: const TextStyle(
                                              color: Color.fromARGB(
                                                  255, 162, 162, 162),
                                              fontSize: 13,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              Text(
                                                shop["price"].toString(),
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Spacer(
                                                flex: 1,
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            DetailPage()),
                                                  );
                                                },
                                                child: Container(
                                                  margin:
                                                      EdgeInsets.only(right: 8),
                                                  height: 32,
                                                  width: 32,
                                                  decoration: BoxDecoration(
                                                      color: Color.fromARGB(
                                                          255, 198, 124, 78),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              6)),
                                                  child: const Icon(
                                                    Icons.add,
                                                    color: Colors.white,
                                                    size: 18,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
