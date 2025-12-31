import 'package:coffee_app/order.dart';
import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final List<String> sizes = ["S", "M", "L"];
  int selectedIndex = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomNavigationBar: Container(
            width: double.infinity,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16), topRight: Radius.circular(16)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade100,
                  blurRadius: 12,
                  spreadRadius: 2,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 26, right: 10, top: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'price',
                            style: TextStyle(
                              color: Color.fromARGB(255, 162, 162, 162),
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            '\$ 4.53',
                            style: TextStyle(
                                color: Color.fromARGB(255, 198, 124, 78),
                                fontSize: 18,
                                fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      MaterialButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => OrderPage()),
                          );
                        },
                        color: Color.fromARGB(255, 198, 124, 78),
                        minWidth: 217,
                        height: 56,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        child: Text(
                          'Buy Now',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                  onPressed: () {}, icon: Icon(Icons.keyboard_arrow_left)),
              Text('Detail',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              Image.asset(
                'assets/images/Icon (1).png',
                color: Colors.black,
              )
            ],
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                  right: 16, bottom: 16, top: 16, left: 32),
              child: ClipRRect(
                child: Image.asset(
                  'assets/images/cofee2.png',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 220,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: const EdgeInsets.only(left: 32),
                        child: Text(
                          'Caffee Mocha',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )),
                    Padding(
                      padding: EdgeInsets.only(left: 32),
                      child: Text('Ice/Hot',
                          style: TextStyle(
                            color: Color.fromARGB(255, 162, 162, 162),
                            fontSize: 12,
                          )),
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.only(left: 32),
                      child: Row(
                        children: [
                          Icon(Icons.star,
                              size: 20,
                              color: Color.fromARGB(255, 251, 190, 33)),
                          Text('4.8',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)),
                          Text(' (230)',
                              style: TextStyle(
                                  color: Color.fromARGB(255, 162, 162, 162),
                                  fontSize: 10)),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 62),
                Row(
                  children: [
                    'assets/images/Mask Group (1).png',
                    'assets/images/Mask Group.png',
                    'assets/images/Mask Group (2).png',
                  ].map((e) {
                    return Container(
                      margin: EdgeInsets.only(left: 8, right: 8),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12)),
                      alignment: Alignment.center,
                      child: Image.asset(
                        e,
                        height: 25,
                        width: 25,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
            Divider(
              height: 16,
              color: Colors.black12,
              indent: 28,
              endIndent: 28,
              thickness: 1,
            ),
            Padding(
                padding: const EdgeInsets.only(left: 32, top: 8),
                child: Text(
                  'Descrption',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                )),
            Padding(
              padding: const EdgeInsets.only(left: 32, top: 8),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 162, 162, 162),
                  ),
                  children: [
                    TextSpan(
                      text:
                          'A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk the fo.. ',
                    ),
                    TextSpan(
                      text: 'Read More',
                      style: TextStyle(
                          color:
                              Color.fromARGB(255, 198, 124, 78), // your color
                          fontWeight: FontWeight.w600,
                          fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 8,
            ),
            Padding(
                padding: const EdgeInsets.only(left: 32, bottom: 12),
                child: Text(
                  'Size',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                )),
            SizedBox(
              height: 41, //
              child: ListView.builder(
                itemCount: sizes.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  bool isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 26),
                      child: Container(
                        width: 94,
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade200,
                              blurRadius: 12,
                              spreadRadius: 2,
                              offset: Offset(0, 4),
                            ),
                          ],
                          color: isSelected
                              ? Color.fromARGB(255, 247, 222, 202)
                                  .withOpacity(0.2)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            width: 1,
                            color: isSelected
                                ? Color.fromARGB(255, 198, 124, 78)
                                : Colors.grey.shade300,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            sizes[index],
                            style: TextStyle(
                              color: isSelected
                                  ? Color.fromARGB(255, 198, 124, 78)
                                  : Colors.black,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ));
  }
}
