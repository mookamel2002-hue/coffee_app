import 'package:flutter/material.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  int quantity = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomNavigationBar: Container(
            width: double.infinity,
            height: 165,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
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
                    children: [
                      Image.asset('assets/images/Wallet.png'),
                      SizedBox(
                        width: 8,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Cash/Wallet',
                            style: TextStyle(color: Colors.black, fontSize: 16),
                          ),
                          Text(
                            '\$5.53',
                            style: TextStyle(
                                color: Color.fromARGB(255, 198, 124, 78),
                                fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      Spacer(flex: 1),
                      Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: IconButton(
                            onPressed: () {},
                            icon: Image.asset('assets/images/Icon (5).png')),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 24,
                  ),
                  MaterialButton(
                    height: 56,
                    minWidth: 327,
                    color: Color.fromARGB(255, 198, 124, 78),
                    onPressed: () {},
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    child: Text('Order',
                        style: TextStyle(color: Colors.white, fontSize: 20)),
                  )
                ],
              ),
            )),
        appBar: AppBar(
          title: Text('Order',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          centerTitle: true,
          leading: Icon(Icons.keyboard_arrow_left),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:
                  const EdgeInsets.only(top: 8, bottom: 8, left: 26, right: 16),
              child: Row(
                children: [
                  Container(
                    height: 35,
                    width: 155,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Color.fromARGB(255, 198, 124, 78)),
                    child: Center(
                      child: Text(
                        'Deliver',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                  Container(
                    height: 38,
                    width: 160,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Color.fromARGB(255, 242, 242, 242)),
                    child: Center(
                      child: Text(
                        'Pick Up',
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 8,
            ),
            Padding(
              padding: EdgeInsets.only(left: 26, top: 8),
              child: Text(
                'Delivery Address',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 26, top: 14),
              child: Text(
                'Jl. Kpg Sutoyo',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 26, top: 4),
              child: Text(
                'Kpg. Sutoyo No. 620, Bilzen, Tanjungbalai.',
                style: TextStyle(
                  color: Color.fromARGB(255, 162, 162, 162),
                  fontSize: 14,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 26, top: 14),
              child: Row(
                children: [
                  Container(
                    margin: EdgeInsets.only(right: 8),
                    height: 26,
                    width: 130,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(width: 1, color: Colors.black54),
                        color: Colors.white),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/Edit Square.png',
                          color: Colors.black,
                        ),
                        SizedBox(width: 2),
                        Text(
                          'Edit Address',
                          style: TextStyle(color: Colors.black, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 26,
                    width: 100,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(width: 1, color: Colors.black54),
                        color: Colors.white),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/Document.png',
                          color: Colors.black,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Add Note',
                          style: TextStyle(color: Colors.black, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 4,
            ),
            Divider(
              height: 16,
              color: Colors.black12,
              indent: 28,
              endIndent: 28,
              thickness: 1,
            ),
            Container(
              padding: const EdgeInsets.only(left: 26, top: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    width: 55,
                    height: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: AssetImage('assets/images/cofee2.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Caffee Mocha',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Deep Foam',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: Image.asset('assets/images/Icon (4).png'),
                        onPressed: () {
                          if (quantity > 0) {
                            setState(() => quantity--);
                          }
                        },
                      ),
                      Text(
                        quantity.toString(),
                        style: const TextStyle(fontSize: 18),
                      ),
                      IconButton(
                        icon: Image.asset('assets/images/Icon (3).png'),
                        onPressed: () {
                          setState(() => quantity++);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 8,
            ),
            Divider(
              height: 16,
              color: Color.fromARGB(255, 198, 124, 78).withOpacity(0.2),
              thickness: 2,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 26, top: 12),
              child: Container(
                padding: EdgeInsets.all(8),
                width: 327,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset('assets/images/Discount.png'),
                    Text(
                      '1 Discount is Applies',
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    Icon(Icons.keyboard_arrow_right)
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 26, top: 24),
              child: Text(
                'Payment Summary',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 26, top: 12, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'price',
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),
                  Text(
                    '\$ 4.53',
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 26, top: 12, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Delivery Fee',
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),
                  Row(
                    children: [
                      Text(
                        '\$2.0',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          decoration: TextDecoration.lineThrough,
                          decorationThickness: 2,
                        ),
                      ),
                      SizedBox(
                        width: 8,
                      ),
                      Text(
                        '\$1.0',
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ));
  }
}
