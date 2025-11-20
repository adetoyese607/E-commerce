// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class CarouselPage extends StatefulWidget {
  const CarouselPage({super.key});

  @override
  State<CarouselPage> createState() => _CarouselPageState();
}

class _CarouselPageState extends State<CarouselPage> {
  final List<List<String>> products = [
    ['assets/beauty.jpeg', 'Beauty', '100 \$'],
    ['assets/cloth.jpg', 'Clothes', '160 \$'],
    ['assets/glasses.jpg', 'Glasses', '125 \$'],
  ];
  int currentIndex = 0;

  void _next() {
    setState(() {
      if (currentIndex < products.length - 1) {
        currentIndex++;
      } else {
        currentIndex = currentIndex;
      }
    });
  }

  void _prev() {
    setState(() {
      if (currentIndex > 0) {
        currentIndex--;
      } else {
        currentIndex = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          GestureDetector(
            onHorizontalDragEnd: (DragEndDetails details) {
              if (details.velocity.pixelsPerSecond.dx > 0) {
                _prev();
              } else if (details.velocity.pixelsPerSecond.dx < 0) {
                _next();
              }
            },
            child: Container(
              height: 600,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(products[currentIndex][0]),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomRight,
                    colors: [
                      Colors.black.withOpacity(.9),
                      Colors.black.withOpacity(.2),
                    ],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 50),
                      width: 90,
                      child: Row(children: _buildIndicator()),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Transform.translate(
              offset: Offset(0, -40),
              child: Container(
                width: double.infinity,
                // height: 70,
                padding: EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      products[currentIndex][1],
                      style: TextStyle(
                        color: Colors.grey[800],
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height:10,),
                    Row(
                      children: [
                         Text(
                      products[currentIndex][2],
                      style: TextStyle(
                        color: Colors.yellow[700],
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 10,),
                    Row(children: [
                      Icon(Icons.star, size: 18, color:  Colors.yellow[700],),
                       Icon(Icons.star,size: 18,  color:  Colors.yellow[700],),
                        Icon(Icons.star,size: 18,  color:  Colors.yellow[700],),
                         Icon(Icons.star,size: 18,  color:  Colors.yellow[700],),
                          Icon(Icons.star,size: 18,  color:  Colors.yellow[700],),
                    ],)
                      ],
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            height: 45,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color:  Colors.yellow[700]
                            ),
                            child: Center(child:  Text(
                                                'ADD TO CART',
                                                style: TextStyle(
                          color: Colors.grey[800],
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                                                ),
                                              ),),
                          ),
                        )
                        ,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildIndicator() {
    List<Widget> indicators = [];
    for (var i = 0; i < products.length; i++) {
      if (currentIndex == i) {
        indicators.add(Indicator(isActive: true));
      } else {
        indicators.add(Indicator(isActive: false));
      }
    }
    return indicators;
  }
}

class Indicator extends StatelessWidget {
  const Indicator({super.key, required this.isActive});
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 4,
        margin: EdgeInsets.only(right: 5),
        decoration: BoxDecoration(
          color: isActive ? Colors.grey[800] : Colors.white,
        ),
      ),
    );
  }
}
