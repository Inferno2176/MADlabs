

import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FoodApp(),
    ));

class FoodApp extends StatefulWidget {
  @override
  State<FoodApp> createState() => _FoodAppState();
}

class _FoodAppState extends State<FoodApp> {
  final formKey = GlobalKey<FormState>();
  String name = "";
  int qty = 1;
  bool cheese = false;
  bool liked = false;

  Widget gap() => const SizedBox(height: 15);

  InputDecoration box(String text) => InputDecoration(
        labelText: text,
        border: OutlineInputBorder(),
      );

  @override
  Widget build(BuildContext context) {
    double total = qty * 8.99 + (cheese ? 1.5 : 0);

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Food Ordering App"),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(15),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                GestureDetector(
                  onTap: () => setState(() => liked = !liked),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800",
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                gap(),

                Row(children: [
                  const Icon(Icons.fastfood, color: Colors.orange),
                  const SizedBox(width: 10),
                  const Text(
                    "Cheese Burger",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  Icon(
                    liked ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                  )
                ]),

                RichText(
                  text: const TextSpan(
                    style: TextStyle(color: Colors.black, fontSize: 16),
                    children: [
                      TextSpan(
                          text: "Price: ",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      TextSpan(
                          text: "\$8.99",
                          style: TextStyle(color: Colors.green)),
                    ],
                  ),
                ),

                gap(),

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "Fresh grilled burger with fries and a soft drink.",
                  ),
                ),

                gap(),

                TextFormField(
                  decoration: box("Customer Name"),
                  validator: (v) =>
                      v!.isEmpty ? "Please enter your name" : null,
                  onSaved: (v) => name = v!,
                ),

                CheckboxListTile(
                  title: const Text("Extra Cheese (+\$1.50)"),
                  value: cheese,
                  onChanged: (v) => setState(() => cheese = v!),
                ),

                Row(
                  children: [
                    const Text("Quantity",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const Spacer(),
                    IconButton(
                        icon: const Icon(Icons.remove_circle),
                        onPressed: () {
                          if (qty > 1) setState(() => qty--);
                        }),
                    Text("$qty", style: const TextStyle(fontSize: 18)),
                    IconButton(
                        icon: const Icon(Icons.add_circle),
                        onPressed: () => setState(() => qty++)),
                  ],
                ),

                gap(),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Order Summary",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text("Burger x $qty"),
                      Text("Extra Cheese: ${cheese ? "Yes" : "No"}"),
                      const Divider(),
                      Text(
                        "Total: \$${total.toStringAsFixed(2)}",
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.green),
                      ),
                    ],
                  ),
                ),

                gap(),

                Row(
                  children: [

                    Expanded(
                      child: ElevatedButton(
                        child: const Text("Order"),
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            formKey.currentState!.save();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "Thank you, $name!\nOrder Placed Successfully.",
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      child: ElevatedButton(
                        child: const Text("Reset"),
                        onPressed: () => setState(() {
                          qty = 1;
                          cheese = false;
                          liked = false;
                        }),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
