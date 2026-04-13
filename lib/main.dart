import 'package:flutter/material.dart';

void main() {
  runApp( 
    MaterialApp(
      home: MyApp(name: "Teknik Informatika", year:2026),
      )
  );
}

// stateless
class MyApp extends StatelessWidget {
  // inisialisasi variable
  final String name;
  final int year;

  //contruction/tempat untuk menerima data dari variable
  MyApp({required this.name, required this.year});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("pertemuan 4"),
        backgroundColor: Colors.blueAccent,
      ),
      body: NumberScreen(),

    );
  }
}

class NumberScreen extends StatefulWidget {
  const NumberScreen({super.key});

  @override
  State<NumberScreen> createState() => _NumberScreenState();
}

class _NumberScreenState extends State<NumberScreen> {

  String name = 'Produk Pertama';
  String imageUrl = 'https://picsum.photos/id/237/200/300';
  int qty = 0;
  int price = 600000;
  int total = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    flex: 20,
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .bold
                        ),
                        ),
                        Image.network(
                          imageUrl,
                          width: 150,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                        Text(total.toString(),
                        style: TextStyle(
                        ),)
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Row(
                      children: [
                         IconButton(
                          icon: Icon(Icons.remove),
                          onPressed: (){
                            setState(() {
                              qty--; 
                              total = qty * price;
                            });
                          }
                         ),
                        Text(qty.toString()),
                        IconButton(
                          icon: Icon(Icons.add),
                          onPressed: (){
                            setState(() {
                              qty++;
                              total = qty * price;
                            });
                          },
                        )
                      ],
                      
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

