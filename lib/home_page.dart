import 'package:flutter/material.dart';
import 'models/car_model.dart';
import 'detail_page.dart';
import 'add_car_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Car> cars = [
    Car(
      name: "Ferrari SF90",
      image: "https://images.unsplash.com/photo-1617814076367-b759c7d7e738",
      price: "Rp 15 Miliar",
      description: "Supercar hybrid dengan tenaga 986 HP.",
      year: "2023",
    ),
    Car(
      name: "Lamborghini Aventador",
      image: "https://images.unsplash.com/photo-1621135802920-133df287f89c",
      price: "Rp 12 Miliar",
      description: "Mesin V12 dengan desain agresif.",
      year: "2022",
    ),
    Car(
      name: "Porsche 911 Turbo S",
      image: "https://images.unsplash.com/photo-1502877338535-766e1452684a",
      price: "Rp 8 Miliar",
      description: "Perpaduan kemewahan dan performa tinggi.",
      year: "2023",
    ),
    Car(
      name: "McLaren 720S",
      image: "https://images.unsplash.com/photo-1542362567-b07e54358753",
      price: "Rp 14 Miliar",
      description: "Desain futuristik dengan performa luar biasa.",
      year: "2022",
    ),
    Car(
      name: "Bugatti Chiron",
      image: "https://images.unsplash.com/photo-1549399542-7e3f8b79c341",
      price: "Rp 50 Miliar",
      description: "Hypercar tercepat dengan tenaga 1500 HP.",
      year: "2024",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Luxury Sport Cars"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: cars.length,
        itemBuilder: (context, index) {
          final car = cars[index];
          return Card(
            margin: const EdgeInsets.all(15),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation: 10,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(car: car),
                  ),
                );
              },
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Image.network(
                      car.image,
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  ListTile(
                    title: Text(
                      car.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Text("${car.year} • ${car.price}"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddCarPage(
                onAdd: (newCar) {
                  setState(() {
                    cars.add(newCar);
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}