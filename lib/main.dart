import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LandingPage(),
    );
  }
}


//  PAGE 1: LANDING PAGE


class LandingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          Image.network(
            "https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg",
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),

          Container(color: Colors.black.withOpacity(0.4)),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Delicious Foods",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding:
                        EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => MenuPage()),
                    );
                  },
                  child: Text("View Menu"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}


//  PAGE 2: MENU PAGE


class MenuPage extends StatelessWidget {
  final List<Map<String, dynamic>> menu = [
    {
      "name": "Biryani",
      "price": 5,
      "rating": 4.6,
      "image":
          "https://images.pexels.com/photos/9609844/pexels-photo-9609844.jpeg"
    },
    {
      "name": "Burger",
      "price": 8,
      "rating": 4.7,
      "image":
          "https://images.pexels.com/photos/1639562/pexels-photo-1639562.jpeg"
    },
    {
      "name": "Pizza",
      "price": 10,
      "rating": 4.8,
      "image":
          "https://images.pexels.com/photos/825661/pexels-photo-825661.jpeg"
    },
    {
      "name": "Pasta",
      "price": 7,
      "rating": 4.5,
      "image":
          "https://images.pexels.com/photos/1279330/pexels-photo-1279330.jpeg"
    },
    {
      "name": "Fries",
      "price": 3,
      "rating": 4.3,
      "image":
          "https://images.pexels.com/photos/1583884/pexels-photo-1583884.jpeg"
    },
    {
      "name": "Cold Drink",
      "price": 2,
      "rating": 4.4,
      "image":
          "https://images.pexels.com/photos/544961/pexels-photo-544961.jpeg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: Text("Menu"),
        backgroundColor: Colors.orange,
      ),

      body: ListView.builder(
        itemCount: menu.length,
        itemBuilder: (context, index) {
          var item = menu[index];

          return Container(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 6)
              ],
            ),
            child: Row(
              children: [

                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    item["image"],
                    height: 80,
                    width: 80,
                    fit: BoxFit.cover,
                  ),
                ),

                SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item["name"],
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      SizedBox(height: 5),
                      Text("\$${item["price"]}"),
                      Row(
                        children: [
                          Icon(Icons.star,
                              color: Colors.orange, size: 16),
                          Text("${item["rating"]}")
                        ],
                      )
                    ],
                  ),
                ),

                IconButton(
                  icon: Icon(Icons.add_circle,
                      color: Colors.orange, size: 30),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OrderPage(item: item),
                      ),
                    );
                  },
                )
              ],
            ),
          );
        },
      ),
    );
  }
}


// PAGE 3: ORDER PAGE


class OrderPage extends StatefulWidget {
  final Map item;

  OrderPage({required this.item});

  @override
  _OrderPageState createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    int total = widget.item["price"] * qty;

    return Scaffold(
      appBar: AppBar(
        title: Text("Order"),
        backgroundColor: Colors.orange,
      ),

      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                widget.item["image"],
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 15),

            Text(widget.item["name"],
                style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                    onPressed: () {
                      if (qty > 1) setState(() => qty--);
                    },
                    icon: Icon(Icons.remove)),
                Text(qty.toString(), style: TextStyle(fontSize: 18)),
                IconButton(
                    onPressed: () {
                      setState(() => qty++);
                    },
                    icon: Icon(Icons.add)),
              ],
            ),

            SizedBox(height: 10),

            Text("Total: \$${total}",
                style: TextStyle(fontSize: 18)),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: Size(double.infinity, 50),
              ),

              onPressed: () {
                // ✅ Show confirmation message
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        "Order placed for ${widget.item["name"]}!"),
                  ),
                );

                // ✅ Show dialog
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text("Order Confirmed"),
                    content: Text(
                        "You ordered ${qty}x ${widget.item["name"]}\nTotal: \$${total}"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context); // close dialog
                          Navigator.pop(context); // go back to menu
                        },
                        child: Text("OK"),
                      )
                    ],
                  ),
                );
              },

              child: Text("Place Order"),
            )
          ],
        ),
      ),
    );
  }
}


